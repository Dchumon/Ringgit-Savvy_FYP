# DOSM CPI: source check and shop mapping

Prepared from the supplied mcoicop.csv and cpi_2d.csv. This document completes source inspection and proposes item mappings; it does not activate CPI pricing.

## 1. Source check

- Lookup: C:/Users/user/Downloads/mcoicop.csv
- CPI: C:/Users/user/Downloads/cpi_2d.csv
- CPI columns: date, division, index.
- 7,854 CPI rows; no duplicate (date, division) keys.
- 1,464 historical entries have missing/non-positive indices and must be excluded from price calculations. Do not turn missing values into zero.
- Latest supplied month: 2026-09-01, with all 13 divisions and overall present.
- Keep division codes as strings so leading zeroes survive import.
- Index levels are not prices or inflation percentages. A pricing factor needs both a base-month and a target-month index.

## 2. Verified division names and proposed game mapping

Mappings below are game modelling choices, not item-level price observations from DOSM.

| Code | Lookup name | Shop item IDs | September 2026 index |
|---|---|---|---:|
| 01 | Food & Beverages | basket, bulk, grocery_delivery (grocery-dominant bundle) | 161.4 |
| 03 | Clothing & Footwear | streetwear_tee, everyday_sneakers, pre_loved_denim_jacket | 93.2 |
| 04 | Housing, Water, Electricity, Gas & Other Fuels | electricity_bill, water_bill, cooking_gas, repair; condo_rent for new rental quotations only | 133.5 |
| 05 | Furnishings, Household Equipment & Routine Household Maintenance | No clear existing item; use for future furniture, household appliances, routine cleaning and appliance maintenance | 127.4 |
| 06 | Health | clinic, dental | 134.2 |
| 07 | Transport | pass, service, compact, sedan, ev (new purchases only) | 125.8 |
| 08 | Information & Communication | phone_case, custom_phone_accessory, screen_cleaning_kit, portable_charger, internet | 91.7 |
| 09 | Recreation, Sport & Culture | music_streaming_pass, video_streaming_pass, digital_book_pass, concert_ticket, gaming_pass, fitness_class | 122.2 |
| 10 | Education | No existing educational service; add tuition or course items if needed | 132.7 |
| 11 | Restaurant & Accommodation Services | specialty_coffee, bubble_tea, viral_dessert_cup, casual_dining_set, delivered_meal; weekend_getaway provisionally | 161.4 |
| 13 | Personal Care, Social Protection & Miscellaneous Goods & Services | personalized_bracelet, clean_beauty_balm, teen_skincare_kit, tinted_lip_gloss, childcare | 135.8 |

## Exceptions and decisions to preserve

- personalized_bracelet belongs with jewellery in 13, although its shop display category is Fashion.
- repair describes plumbing/electrical work on the dwelling: use 04. Appliance repair would use 05.
- digital_book_pass is recreational reading, not automatically an educational service.
- Device accessory mapping to 08 is a broad proxy; refine with detailed classifications if precision is required.
- Food classification needs care: the supplied lookup contains both Food away from home under 01 and Restaurants/cafés under 11. The table uses 11 as the explicit restaurant/prepared-meal proxy. Review detailed definitions before claiming an exact official item classification.
- grocery_delivery: preferably split groceries (01) from a separately priced delivery service. Do not invent component weights.
- delivered_meal: 11 is a whole-bundle proxy until food and delivery charges are separated.
- weekend_getaway: 11 is provisional for an accommodation-led package; separate transport (07) and recreation (09) if component prices are known.
- kampung_home, flat_home, terrace_home, bungalow: exclude house purchase prices from CPI adjustment. Use a separate property-price model.
- donation: exclude transfers/donations from CPI adjustment.
- Do not reprice existing loan principal, agreed instalments or saved asset resale values when CPI changes. Rental changes require an explicit game rule; do not silently rewrite an existing agreement.
- Divisions 02 (Alcoholic Beverages & Tobacco) and 12 (Insurance & Financial Services) are present in the data but outside the requested categories. Do not delete them from the source dataset.
- Assign cpiDivision to individual items separately from ProductType. Mixed shop categories cannot reliably use one CPI code.

## Next step

Choose a published base month that the game's starting prices represent. Retain the original CSV files, import valid CPI observations, and calculate adjusted price = base price * target index / base index. Steps 3 onward have not been performed.
