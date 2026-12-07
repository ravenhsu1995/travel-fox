-- Re-add KRW (韓圓) to the supported currency list. 0004 narrowed
-- expenses.currency to 8 values; this widens it to the 9-value Currency
-- enum in lib/types.ts (TWD/USD/CNY/NZD/JPY/KRW/EUR/GBP/CAD).

alter table expenses
  drop constraint if exists expenses_currency_check;

alter table expenses
  add constraint expenses_currency_check
  check (currency in ('TWD','USD','CNY','NZD','JPY','KRW','EUR','GBP','CAD'));
