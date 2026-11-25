set -e
cd /root/space-corpus
export HOME=/root
read -r TOKEN < /root/.fdl_token || true
[ -z "$TOKEN" ] && { echo NO_TOKEN; exit 1; }
echo "token len ${#TOKEN}"

cat > .gitignore <<'EOF'
*.log
raw/
*.py
_tmp_*
EOF
cat > README.md <<'EOF'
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

图片：IE / SC / CH 以 NASA Image and Video Library（公有领域）为主；HT 为公开网络图片检索结果，仅作脑暴参考，对外发布请替换为已授权图片。
EOF

git init -q 2>/dev/null || true
git config user.email "evenna@users.noreply.github.com"
git config user.name "Evenna"
git add -A
git commit -qm "space hotel corpus: 400 entries + 400 images" || true
git branch -M main

curl -s -X POST https://api.github.com/user/repos \
  -H "Authorization: token $TOKEN" \
  -H "Accept: application/vnd.github+json" \
  -d '{"name":"space-corpus","description":"Space hotel brainstorming corpus: 400 entries with images","private":false,"has_issues":false,"has_wiki":false}' > /tmp/repo.json
head -c 200 /tmp/repo.json; echo

git remote remove origin 2>/dev/null || true
git remote add origin "https://${TOKEN}@github.com/Evenna/space-corpus.git"
git push -q -u origin main --force && echo PUSH_OK
