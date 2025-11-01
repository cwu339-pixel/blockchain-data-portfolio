# 链上交易追踪与鲸鱼分析（TOKEN: <你的代币符号>）

## 背景
说明为什么选择该代币（市值/事件/波动性等）。链上数据透明，适合识别关键地址行为模式。

## 研究问题（RQs）
- RQ1：过去 N 天的交易量/活跃地址如何变化？是否与公告/宏观事件同频？
- RQ2：前 20 大地址的持仓与净流向如何？是否有集中建仓/派发？
- RQ3：是否存在异常频次/大额交易的地址群体（做市/机器人/庄家）？

## 数据与方法
- 数据源：Dune Analytics / Etherscan API / ERC-20 Transfer 事件
- 指标口径：交易量、活跃地址、前20净流向，日级粒度（UTC）
- 工具链：Dune SQL → CSV → Python(Pandas/Matplotlib)

## 主要发现（示例）
- 公告前 12h 出现交易峰值；
- 前 3 大地址在 T-3~T 日净买入占流通量 ~4.7%；
- 某地址每小时定投 2 次，疑似做市。

## 图表
- `figures/tx_volume_trend.png`
- `figures/top20_netflow.png`
- `figures/address_heatmap.png`

## 复现
1) 在 `queries/*.sql` 中替换 `<token_contract_address>` 与时间窗口；  
2) 导出 CSV 至 `data/`；  
3) 运行 `notebooks/whale_trace.ipynb` 生成图表。

## 建议/洞察（可选）
- 公告窗口关注集中净流入的地址；
- 结合 CEX 流向进一步归因。
