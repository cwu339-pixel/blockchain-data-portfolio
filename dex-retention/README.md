# DEX 用户留存与行为分析（Protocol: <Uniswap/PancakeSwap>）

## 研究问题（RQs）
- RQ1：过去 N 天的新用户数量与首次交易分布？
- RQ2：新用户在首日后的 7/30 天留存率分别是多少？
- RQ3：按交易频次/间隔分层后，各层的占比与贡献？

## 数据与方法
- 数据源：Dune（Swaps/Trades 事件表）
- 用户定义：首笔与合约交互的地址记为“新用户”
- 留存口径：Day0 = 首次交易日；Day7/30 是否仍有≥1次交易
- 工具链：Dune SQL → CSV → Python

## 主要发现（示例）
- 7日留存 ≈ 21%，30日留存 ≈ 11%；
- 58% 用户仅交易一次即流失；高频用户（≥5次/月）贡献 70%+ 成交。

## 图表
- `figures/retention_curve_7d.png`
- `figures/user_segments.png`

## 复现
1) 在 `queries/*.sql` 中替换 `<UNISWAP_SWAPS_TABLE>`；
2) 导出 `new_users.csv` 与 `cohort_retention.csv`；
3) 运行 `notebooks/dex_retention.ipynb` 生成图表。

## 建议（示例）
- 首次交易后 24h 提供二次激励；
- 补充教育内容降低第一次后的流失；
- 在成交页增强“再下一单”入口与跨池引导。
