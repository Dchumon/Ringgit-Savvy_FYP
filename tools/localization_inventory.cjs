// List Dart string templates to audit bundled translation coverage.
const fs = require('fs');
const path = require('path');
function strings(source) {
  const found = [];
  function quoted(start) {
    const q = source[start];
    let value = '', i = start + 1, arg = 0;
    while (i < source.length) {
      if (source[i] === '\\') { value += source.slice(i, i + 2); i += 2; continue; }
      if (source[i] === q) { found.push(value); return i + 1; }
      if (source[i] === '$' && source[i + 1] === '{') {
        i += 2; let depth = 1;
        while (i < source.length && depth) {
          if (source[i] === "'" || source[i] === '"') { i = quoted(i); continue; }
          if (source[i] === '{') depth++;
          if (source[i] === '}') depth--;
          i++;
        }
        value += `{${arg++}}`; continue;
      }
      if (source[i] === '$' && /[a-zA-Z_]/.test(source[i + 1] || '')) {
        i += 2; while (/[a-zA-Z_0-9]/.test(source[i] || '')) i++;
        value += `{${arg++}}`; continue;
      }
      value += source[i++];
    }
    return i;
  }
  for (let i = 0; i < source.length;) {
    if (source.slice(i, i + 2) === '//') { const end = source.indexOf('\n', i); i = end < 0 ? source.length : end; }
    else if (source.slice(i, i + 2) === '/*') { const end = source.indexOf('*/', i + 2); i = end < 0 ? source.length : end + 2; }
    else if (source[i] === "'" || source[i] === '"') i = quoted(i);
    else i++;
  }
  return found.map(value => value.replace(/\\n/g, '\n').replace(/\\'/g, "'").replace(/\\"/g, '"'));
}
function files(dir) {
  return fs.readdirSync(dir, {withFileTypes: true}).flatMap(entry => entry.isDirectory() ? files(path.join(dir, entry.name)) : [path.join(dir, entry.name)]);
}
function inventory() {
  return [...new Set(files('lib').filter(p => p.endsWith('.dart') && !p.includes('localization') && !p.includes('l10n')).flatMap(p => strings(fs.readFileSync(p, 'utf8'))))]
    .filter(s => /[A-Za-z]/.test(s) && !/^(package:|dart:|assets\/|https?:)/.test(s))
    .sort();
}
module.exports = {strings, inventory};
if (require.main === module) {
  if (process.argv.includes('--check')) {
    const en = JSON.parse(fs.readFileSync('lib/l10n/app_en.arb', 'utf8'));
    const ms = JSON.parse(fs.readFileSync('lib/l10n/app_ms.arb', 'utf8'));
    const entries = Object.entries(en).filter(([key]) => !key.startsWith('@'));
    const keys = new Set(entries.map(([, value]) => value.replace(/''/g, "'").replace(/\{arg(\d+)\}/g, '{$1}')));
    const missingKeys = entries.filter(([key]) => !Object.hasOwn(ms, key));
    if (missingKeys.length) {
      console.error('Untranslated ARB keys: ' + missingKeys.map(([key]) => key).join(', '));
      process.exitCode = 1;
    }
    // Existing Malay product/avatar names, branding, and internal diagnostics.
    const unchanged = new Set([
      'Bakul Dapur', 'Banglo Mewah', 'Condo Sewa', 'EV Bandar', 'Flat Bandar',
      'Seri Pagi', 'Hospital Seri Bayu', 'Stesen Merpati', 'Motor Kenari',
      'Warung Sudut Kita', 'Bazar Pelangi', 'Wisma Sentosa', 'Farmasi Bunga Raya',
      'RM 45 × 18', 'RM 60 × 12', '{0} / kg',
      'Keluarga Saya', 'Kereta Kompak', 'Kuih', 'Nasi Lemak', 'Ringgit Savvy',
      'RinggitSavvy', 'Rumah Kampung', 'Rumah Papan', 'Rumah Teres', 'PTPTN',
      'Sedan Keluarga', 'Semi-D Harmoni', 'SUPABASE_ANON_KEY', 'SUPABASE_URL',
      'Duplicate CPI observation: {0}/{1}', 'Missing CPI base month',
      'No complete CPI month', 'Household setup failed: {0}\n{1}',
      'Ayam Express', 'Dapur Seri', 'Bengkel Maju', 'Kedai Kitar', 'Ria Arena',
      'B40', 'M40', 'T20',
      'Langkawi', 'Kota Kinabalu', 'Tokyo', 'Kuala Lumpur', 'KUL', 'LGK', 'BKI', 'HND',
      'KUL – {0} · {1}', // Stored ticket name. The purchase view translates the cabin.
      // The receipt prints RM and the brand with a bitmap glyph for each letter.
      'RINGGIT SAVVY', ...'RM', ...'RINGGITSAVVY',
    ]);
    const missing = inventory().filter(s => /^[A-Z]|^\{\d+\}.*[a-z]/.test(s) && !/^RM[\d\s,.]+(?:[–-](?:RM)?[\d\s,.]+)?$/.test(s) && !keys.has(s) && !unchanged.has(s));
    if (missing.length) {
      console.error('Missing Malay translations:\n' + missing.join('\n'));
      process.exitCode = 1;
    } else {
      console.log(`Translation coverage passed (${keys.size} bundled entries).`);
    }
  } else {
    console.log(JSON.stringify(inventory(), null, 2));
  }
}
