import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { withSupabase } from "jsr:@supabase/server@^1";
import { parse } from "jsr:@std/csv@1";

// DOSM monthly CPI by division, CC BY 4.0:
// https://open.dosm.gov.my/data-catalogue/cpi_headline
const source = "https://storage.dosm.gov.my/cpi/cpi_2d.csv";
const required = ["01", "03", "04", "05", "06", "07", "08", "09", "10", "11", "13"];

export default {
  // Administrative sync: never allow publishable keys to trigger database writes.
  fetch: withSupabase({ auth: "secret" }, async (req, ctx) => {
    if (req.method !== "POST") {
      return Response.json({ error: "Use POST" }, { status: 405 });
    }

    let processed = 0;
    try {
      const response = await fetch(source, {
        signal: AbortSignal.timeout(30_000),
        cache: "no-store",
      });
      if (!response.ok) throw new Error(`DOSM returned HTTP ${response.status}`);
      const csv = (await response.text()).replace(/^\uFEFF/, "");
      const header = csv.split(/\r?\n/, 1)[0].trim();
      if (header !== "date,division,index") {
        throw new Error("Unexpected DOSM CSV columns; no records written");
      }

      const raw = parse(csv, { skipFirstRow: true });
      const rows: { date: string; division: string; index: number }[] = [];
      const seen = new Set<string>();
      const months = new Map<string, Set<string>>();
      let missing = 0;
      for (const row of raw) {
        const date = row.date?.trim();
        const division = row.division?.trim();
        const value = row.index?.trim();
        if (!date || !/^\d{4}-\d{2}-01$/.test(date) ||
            Number.isNaN(Date.parse(date)) || !division ||
            !/^(overall|0[1-9]|1[0-3])$/.test(division)) {
          throw new Error("Invalid DOSM date/division; no records written");
        }
        if (!value || value.toLowerCase() === "null") {
          missing++;
          continue;
        }
        const index = Number(value);
        if (!Number.isFinite(index) || index <= 0) {
          throw new Error("Invalid DOSM index; no records written");
        }
        const key = `${date}/${division}`;
        if (seen.has(key)) throw new Error("Duplicate DOSM observation; no records written");
        seen.add(key);
        rows.push({ date, division, index });
        if (!months.has(date)) months.set(date, new Set());
        months.get(date)!.add(division);
      }
      const complete = [...months.keys()]
        .filter((date) => required.every((code) => months.get(date)!.has(code)))
        .sort();
      const latest = complete.at(-1);
      if (!latest || latest < "2026-09-01") {
        throw new Error("DOSM has no complete month at or after the game base; no records written");
      }

      // Validate the entire input before writing. Retries safely repeat upserts.
      for (let offset = 0; offset < rows.length; offset += 500) {
        const batch = rows.slice(offset, offset + 500);
        const { error } = await ctx.supabaseAdmin
          .from("cpi_monthly")
          .upsert(batch, { onConflict: "date,division" });
        if (error) throw new Error(error.message);
        processed += batch.length;
      }
      const result = {
        success: true,
        source,
        processed_rows: processed,
        skipped_missing_indices: missing,
        latest_complete_month: latest,
        completed_at: new Date().toISOString(),
      };
      console.info("DOSM CPI sync completed", result);
      return Response.json(result);
    } catch (error) {
      const message = error instanceof Error ? error.message : "Unknown sync error";
      console.error("DOSM CPI sync failed", { message, processed_rows: processed });
      return Response.json({ success: false, error: message, processed_rows: processed },
        { status: 500 });
    }
  }),
};
