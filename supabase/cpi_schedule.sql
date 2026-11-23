-- Prerequisites: enable pg_cron and pg_net in Supabase Extensions.
-- In Supabase Vault, create:
--   cpi_project_url = your project URL, without a trailing slash
--   cpi_sync_secret_key = the default sb_secret_... key used in your successful test
-- Do not put the key into this file or Flutter.
-- Daily at 01:00 UTC = 09:00 Asia/Kuala_Lumpur with default UTC cron settings.

do $$
begin
  if (select count(*) from vault.decrypted_secrets
      where name = 'cpi_project_url') <> 1 or
     (select count(*) from vault.decrypted_secrets
      where name = 'cpi_sync_secret_key') <> 1 then
    raise exception 'Create exactly one Vault secret for each CPI name first';
  end if;
end;
$$;

select cron.schedule(
  'sync-dosm-cpi-daily',
  '0 1 * * *',
  $job$
    select net.http_post(
      url := rtrim((select decrypted_secret from vault.decrypted_secrets
                    where name = 'cpi_project_url'), '/')
             || '/functions/v1/sync-dosm-cpi',
      headers := jsonb_build_object(
        'Content-Type', 'application/json',
        'apikey', (select decrypted_secret from vault.decrypted_secrets
                   where name = 'cpi_sync_secret_key')
      ),
      body := '{}'::jsonb,
      timeout_milliseconds := 120000
    );
  $job$
);

-- Checks registration only; this does not trigger the function.
select jobid, jobname, schedule, active
from cron.job where jobname = 'sync-dosm-cpi-daily';

-- After a scheduled run, check function Invocations/Logs for HTTP 200 and
-- "DOSM CPI sync completed". Cron success alone only proves request submission.
