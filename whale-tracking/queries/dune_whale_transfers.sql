-- Dune SQL: ERC20 transfers for a chosen token in a time window
WITH params AS (
  SELECT 
    LOWER('<token_contract_address>') AS token,
    NOW() - INTERVAL '30 days' AS t_start,
    NOW() AS t_end
)
, xfers AS (
  SELECT 
    block_time,
    tx_hash,
    LOWER("from") AS from_addr,
    LOWER("to")   AS to_addr,
    (value / 1e18)::numeric AS amount
  FROM erc20."ERC20_evt_Transfer" t, params p
  WHERE LOWER(contract_address) = p.token
    AND block_time BETWEEN p.t_start AND p.t_end
)
SELECT 
  DATE_TRUNC('day', block_time) AS day,
  COUNT(*) AS tx_count,
  SUM(amount) AS vol_token,
  COUNT(DISTINCT from_addr) + COUNT(DISTINCT to_addr) AS active_addrs
FROM xfers
GROUP BY 1
ORDER BY 1;
