param([string]$Source = 'C:\Users\user\Downloads\capstone2\cpi_2d.csv')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$rows = @(Import-Csv -LiteralPath $Source | Where-Object { $_.index -ne '' -and [double]$_.index -gt 0 })
$dataDirectory = Join-Path $root 'assets/data'
New-Item -ItemType Directory -Path $dataDirectory -Force | Out-Null
$records = @($rows | ForEach-Object { [ordered]@{date=$_.date;division=$_.division;index=[double]$_.index} })
$records | ConvertTo-Json -Compress | Set-Content -LiteralPath (Join-Path $dataDirectory 'cpi_2d.json') -Encoding utf8
$sql = @'
-- DOSM CPI import, generated from the user-supplied cpi_2d.csv.
-- Source: https://open.dosm.gov.my/data-catalogue/cpi_headline (CC BY 4.0)
create table if not exists public.cpi_monthly (
  date date not null,
  division text not null check (division = 'overall' or division ~ '^(0[1-9]|1[0-3])$'),
  "index" numeric not null check ("index" > 0),
  primary key (date, division)
);
alter table public.cpi_monthly enable row level security;
drop policy if exists "Anyone can read CPI" on public.cpi_monthly;
create policy "Anyone can read CPI" on public.cpi_monthly
  for select to anon, authenticated using (true);
revoke all on public.cpi_monthly from anon, authenticated;
grant select on public.cpi_monthly to anon, authenticated;

'@
$sql += "`ninsert into public.cpi_monthly (date, division, `"index`") values`n"
$values = @($rows | ForEach-Object { "('$($_.date)', '$($_.division)', $($_.index))" })
$sql += ($values -join ",`n")
$sql += "`non conflict (date, division) do update set `"index`" = excluded.`"index`";`n"
[IO.File]::WriteAllText((Join-Path $root 'supabase/cpi_import.sql'), $sql)
$mapping = @{
 '01' = @('basket','bulk','grocery_delivery')
 '03' = @('streetwear_tee','everyday_sneakers','pre_loved_denim_jacket')
 '04' = @('electricity_bill','water_bill','cooking_gas','repair','condo_rent')
 '06' = @('clinic','dental')
 '07' = @('pass','service','compact','sedan','ev')
 '08' = @('phone_case','custom_phone_accessory','screen_cleaning_kit','portable_charger','internet')
 '09' = @('music_streaming_pass','video_streaming_pass','digital_book_pass','concert_ticket','gaming_pass','fitness_class')
 '11' = @('specialty_coffee','bubble_tea','viral_dessert_cup','casual_dining_set','delivered_meal','weekend_getaway')
 '13' = @('personalized_bracelet','clean_beauty_balm','teen_skincare_kit','tinted_lip_gloss','childcare')
}
$shopPath = Join-Path $root 'lib/src/screens/shop_screen.dart'
$shop = [IO.File]::ReadAllText($shopPath)
foreach ($code in $mapping.Keys) {
  foreach ($itemId in $mapping[$code]) {
    $pattern = "ShopItem\(id: '$itemId', (?!cpiDivision:)"
    $shop = [regex]::Replace($shop, $pattern, "ShopItem(id: '$itemId', cpiDivision: '$code', ")
  }
}
[IO.File]::WriteAllText($shopPath, $shop)
Write-Output "Prepared $($rows.Count) CPI observations and category mappings."
