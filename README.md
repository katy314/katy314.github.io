# 網工班學習歷程

用 Obsidian 寫作、Quartz 產生網站、GitHub Pages 發布的個人學習部落格。

- 網站：https://katy314.github.io
- Repo：https://github.com/katy314/katy314.github.io（分支 `main`）
- 規則：[AGENTS.md](AGENTS.md)（AI 每次動手前必讀）

---

## 1. 資料夾結構

```
katy314.github.io/          ← Obsidian 筆記庫 ＝ Git repo
├── raw/                    ← 原始素材（只收不改）        🔒 不公開、不上 GitHub
├── wiki/                   ← AI 整理的概念頁             🔒 不公開、不上 GitHub
│   ├── index.md            ←   概念索引＋標籤字典
│   └── log.md              ←   更新日誌
├── content/                ← 我的文章                    🌐 公開到網站
│   ├── index.md            ←   網站首頁（依分類列出文章）
│   ├── 基礎技術/           ←   分類：網路與資安基礎
│   ├── AI協作建站/         ←   分類：和 AI 一起建置部落格
│   ├── attachments/        ←   文章圖片
│   └── _drafts/            ←   草稿                      🔒 不公開、不上 GitHub
├── templates/              ← Obsidian 模板
├── AGENTS.md / CLAUDE.md   ← AI 規則
├── 首次安裝.bat            ← 第一次使用時安裝套件
├── 發布.bat                ← 存檔＋上傳文章
├── 驗收清單.md
├── .gitignore              ← 擋住 raw、wiki、草稿、日記、Obsidian 設定、金鑰
├── .github/workflows/      ← GitHub Actions 自動建置
└── quartz/ …               ← Quartz 系統檔（不要改）
```

**只有 `content/`（扣掉 `_drafts/`）會出現在網站上。**

---

## 2. 第一次使用

1. 點兩下 **`首次安裝.bat`**：自動安裝網站需要的套件（不會上傳任何東西）
2. 打開 Obsidian →「開啟資料夾作為儲存庫」→ 選 `文件\katy314.github.io`
3. 設定 → 核心外掛 → 開啟「範本」（模板資料夾已設定為 `templates`）

---

## 3. 寫一篇文章

1. 在 Obsidian 新增筆記，預設會建在 `content/_drafts/`
2. 插入「文章模板」，寫完內容
3. 照 [AGENTS.md 第 4 節](AGENTS.md) 的**發文前檢查清單**檢查
4. 把檔案拖到對應的**分類資料夾**（例如 `content/基礎技術/`），檔名改成 `YYYY-MM-DD-標題`
5. 在 `content/index.md` 對應的分類底下加上這篇的連結
6. 本機預覽：
   ```bash
   npx quartz build --serve
   ```
   打開 http://localhost:8080 ，看完按 `Ctrl + C` 結束
7. 點兩下 **`發布.bat`**：
   - 輸入「改了什麼」「為什麼改」
   - 確認要上傳的 commit，輸入 `Y` 才會上傳
   - 1–2 分鐘後網站更新

---

## 4. 讓 AI 整理筆記（LLM Wiki）

1. 把課堂筆記放進 `raw/`（例：`raw/2026-12-15-路由課筆記.md`）
2. 在這個資料夾開啟 Codex 或 Claude Code
3. 說「消化 raw/2026-12-15-路由課筆記」
4. AI 先給摘要 → 你確認 → AI 更新 `wiki/`、`wiki/index.md`、`wiki/log.md`
5. wiki 不公開；想公開的內容由你自己寫成 `content/` 文章

---

## 5. Git 存檔規則

| 規則 | 做法 |
| --- | --- |
| 一個 commit 只做一件事 | 新增文章、改首頁、改設定分開存 |
| 說明用中文，寫清楚改了什麼、為什麼 | `git commit -m "新增文章：OSPF" -m "為什麼：整理 12/15 課程"` |
| 改壞了用 revert | `git log --oneline` 找到編號 → `git revert 編號` → `git push` |
| 不刪紀錄重來 | 不用 `git reset --hard`、`git push --force` |
| push 前先確認 | `git log origin/main..HEAD --oneline` 看要上傳哪些 |

常用指令：

```bash
git status                 # 看哪些檔案改了
git diff                   # 看改了什麼
git log --oneline          # 看歷史
git revert <編號>          # 用新的 commit 抵銷某次修改
```

---

## 6. 注意事項

- **raw/ 和 wiki/ 不在 GitHub 上，沒有雲端備份。** 請另外備份（例如定期複製到隨身碟或雲端硬碟）。
- 文章發布後不要再移動或改名，網址會改變；要新增分類請照 AGENTS.md 的分類規則。
- 刪除或改名文章後，瀏覽器可能暫存舊選單幾分鐘，用無痕視窗（`Ctrl + Shift + N`）確認。
- 舊網站 https://katy314.github.io/network-notes/ 仍保留，之後再決定是否刪除。
