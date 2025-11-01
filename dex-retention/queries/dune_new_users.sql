-- Dune SQL: Identify new users and their activity days for a DEX
WITH swaps AS (
  SELECT 
    block_time::date AS day,
    tx_hash,
    LOWER(trader) AS user
  FROM <UNISWAP_SWAPS_TABLE>   -- e.g., dex.trades_uniswap_v3 (adjust to actual public table)
  WHERE block_time >= NOW() - INTERVAL '60 days'
)
, first_tx AS (
  SELECT user, MIN(day) AS first_day
  FROM swaps
  GROUP BY 1
)
SELECT s.user, f.first_day, s.day
FROM swaps s
JOIN first_tx f USING(user);
