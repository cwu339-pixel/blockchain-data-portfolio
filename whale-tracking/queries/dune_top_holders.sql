-- Dune SQL: Top addresses by 30d net inflow for the token
WITH x AS (
  SELECT 
    LOWER("from") AS from_addr,
    LOWER("to")   AS to_addr,
    (value / 1e18)::numeric AS amount
  FROM erc20."ERC20_evt_Transfer"
  WHERE LOWER(contract_address) = LOWER('<token_contract_address>')
    AND block_time >= NOW() - INTERVAL '30 days'
)
, flows AS (
  SELECT addr,
         SUM(in_amt) AS in_amt,
         SUM(out_amt) AS out_amt,
         SUM(in_amt - out_amt) AS net_amt
  FROM (
    SELECT to_addr AS addr, SUM(amount) AS in_amt, 0 AS out_amt FROM x GROUP BY 1
    UNION ALL
    SELECT from_addr AS addr, 0, SUM(amount) FROM x GROUP BY 1
  ) t
  GROUP BY 1
)
SELECT * FROM flows ORDER BY net_amt DESC LIMIT 20;
