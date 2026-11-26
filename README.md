# SPACE·HOTEL CORPUS

太空旅馆脑暴语料库 · 四类各 100 条，共 400 条，每条配一张实拍图。

| 维度 | 说明 | 文件 |
|---|---|---|
| IE 太空处境 | 独立于地球的物理规则与工程现实 | `ie.json` |
| HT 地球已有方案 | 地球上已成熟、可整件搬上去的产品 | `ht.json` |
| SC 场景 | 一个具体的人 + 一个具体时刻 + 情绪 | `sc.json` |
| CH 挑战 | 卡住人的硬约束 + 一句反转 | `ch.json` |

- `index.html` — 400 条浏览页（四标签 + 关键词搜索）
- `corpus.js` — 与 `data.js` / `spice.js` 字段一致的四个数组，可直接合并
- `img/` — 400 张配图，来源与尺寸记录在每条数据的 `img_credit` / `img_size`

图片：来自花瓣、ArtStation、NASA Image Library，来源记录在 `img_src` / `img_credit` / `img_url`。花瓣与 ArtStation 图版权归原作者，仅作内部脑暴参考，对外发布请替换为已授权图片。
