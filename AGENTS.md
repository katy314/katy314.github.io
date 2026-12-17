# AGENTS.md — 網工班學習歷程 筆記庫規則

> 給所有 AI 助手（Codex、Claude Code 等）。**每次動手前都先讀完這份檔案**，這份是唯一的規則來源。
> 這個資料夾同時是 Obsidian 筆記庫、Git repo（katy314/study-blog）和 Quartz 網站。
> 網站：https://katy314.github.io/study-blog/

---

## 0. 必須先停下來問我的事（優先於以下所有規則）

以下情況一定要**先問我，等我明確同意後才能執行**。問的時候說清楚：要做什麼、動到哪個檔案或位置。

| # | 情況 | 包含範圍 |
| --- | --- | --- |
| 1 | 刪除檔案 | 刪除任何文章、圖片、wiki 頁、腳本、紀錄檔；`git rm`；會自我刪除的腳本 |
| 2 | 動這個資料夾以外的地方 | 這個 repo 資料夾以外的任何位置、其他 Obsidian 筆記庫、GitHub 網站上的設定 |
| 3 | 需要密碼或登入 | GitHub 授權、任何帳號登入、權限確認視窗 |
| 4 | 發布 | `git push`、`npx quartz sync`，或任何會讓網站更新的動作 |

可以直接做：讀取、檢查、本機預覽；在 `raw/` 以外新增或修改檔案；在本機 `git commit`（依第 6 節）。

---

## 1. 三個資料夾

| 資料夾 | 用途 | 誰寫 | 公開？ | 上 GitHub？ |
| --- | --- | --- | --- | --- |
| `raw/` | 原始素材：課堂筆記、網頁剪藏、講義、指令輸出 | 我放進去 | 否 | 否 |
| `wiki/` | AI 整理的概念頁，一個概念一頁；含 `index.md`（索引）和 `log.md`（日誌） | AI 整理、我審 | 否 | 否 |
| `content/` | 我寫的文章，**唯一會公開**的資料夾 | 我寫 | 是 | 是 |

其他：
- `templates/`：Obsidian 模板（上 GitHub，不發布到網站）
- `content/attachments/`：文章用的圖片
- `content/_drafts/`：草稿（不上 GitHub、不發布）
- `quartz/`、`node_modules/`、`.quartz/`：Quartz 系統檔，**不要改**

### raw/ — 只收不改
- 只能新增檔案，**不能修改、不能刪除**已存在的素材。
- AI 只讀，整理結果寫到 `wiki/`。

### wiki/ — 概念頁
- 一個概念一頁，檔名就是概念名稱，例如 `wiki/VLAN.md`。
- 每頁結尾有 `## 相關`，列 2–5 個相關頁。
- frontmatter 的 `sources:` 要寫出依據的 raw 檔，例如 `"[[raw/2026-12-14-路由課筆記]]"`。
- 每次新增或修改 wiki，都要更新 `wiki/index.md`，並在 `wiki/log.md` 最上方追加一筆：`## [日期] 動作 | 對象`。
- 不確定的內容寫成 `> [!question] 待查證`，不可自己編造。

### content/ — 公開文章
- 只放「我寫、準備公開」的文章。
- `content/index.md` 是網站首頁，新增文章後要把連結加到對應分類底下。

### content/ 的主題分類
文章一律放在分類資料夾裡，不放在 `content/` 根目錄。

| 資料夾 | 網站顯示名稱 | 放什麼 |
| --- | --- | --- |
| `content/基礎技術/` | 基礎技術 | 網路與資安的基礎概念（VPN、VLAN、路由…） |
| `content/雲端證照/` | 雲端證照 | 雲端證照的比較、準備與考試心得（AWS、Google Cloud…） |
| `content/AI協作建站/` | AI 協作建站 | 和 AI 一起建置這個部落格的過程與工具 |

- 新增分類：建立資料夾 → 放一個 `index.md`（frontmatter 寫 `title: 顯示名稱` 和一句說明）→ 在首頁加上這個分類的區塊 → 更新本表。
- 資料夾名稱不用空白；網站顯示名稱寫在該資料夾的 `index.md`。
- **文章發布後不要再移動或改名**，網址會改變、別人手上的連結會失效。真的要搬，要在文章 frontmatter 加 `aliases` 讓舊網址轉到新網址，並先問我。

---

## 2. 檔名規則

| 種類 | 規則 | 範例 |
| --- | --- | --- |
| 文章 | `content/分類/YYYY-MM-DD-標題.md` | `content/基礎技術/2026-12-15-OSPF筆記.md` |
| 草稿 | 放 `content/_drafts/`，或檔名結尾 `.draft.md` | `content/_drafts/2026-12-16-VLAN實作.md` |
| 圖片 | `content/attachments/文章簡稱-序號-說明.jpg`，英數與連字號 | `ospf-01-topology.jpg` |
| 原始素材 | `raw/YYYY-MM-DD-主題.md` | `raw/2026-12-15-路由課筆記.md` |
| wiki 概念頁 | `wiki/概念名稱.md` | `wiki/Trunk.md` |
| 日記 | 放 `日記/` 或 `diary/` 資料夾 | `日記/2026-12-14.md` |

- 檔名不要用空白、`&`、`#`、`?`、`%`。
- 文章 frontmatter 至少要有：`title`、`date`、`tags`。

---

## 3. 不能公開的東西

以下內容**不可以**出現在 `content/` 或任何會上 GitHub 的檔案：

- 密碼、API 金鑰、token、私鑰、憑證檔（`.env`、`.key`、`.pem`、`id_rsa`…）
- 真實的內網 IP、設備帳密、教室或公司網路的實際設定（實作請改成範例 IP，例如 `192.168.10.0/24`）
- 個人資料：身分證字號、電話、地址、私人 email
- 他人的姓名、照片、作品（同學、老師、講義、白板照片），除非本人同意
- 未經授權的課程講義、付費教材原文
- `raw/`、`wiki/`、草稿、日記的內容
- `content/` 文章裡**不能用 `[[ ]]` 連到 wiki 或 raw**（網站上會變成失效連結，也會暴露私人檔名）

`.gitignore` 已擋住 `raw/`、`wiki/`、草稿、日記、`.obsidian/` 和常見金鑰檔，但**不要依賴它**，發文前仍要檢查。

---

## 4. 發文前檢查清單

把文章從 `_drafts/` 搬到 `content/` 之前，逐項確認：

- [ ] 內容沒有第 3 節列出的任何東西
- [ ] 沒有 `[[ ]]` 連到 `wiki/` 或 `raw/`；只連 `content/` 裡的文章
- [ ] frontmatter 有 `title`、`date`、`tags`，沒有 `draft: true`
- [ ] 檔名符合第 2 節，並放在正確的分類資料夾
- [ ] 圖片都在 `content/attachments/`，打開看過沒有拍到別人或私人畫面
- [ ] `content/index.md` 對應分類底下已加上這篇的連結
- [ ] 本機預覽過：`npx quartz build --serve` → http://localhost:8080
- [ ] `git status` 確認這次要上傳的檔案只有預期的那些

---

## 5. LLM Wiki 操作

- **Ingest（消化素材）**：我說「消化 raw/xxx」→ 先用 3–5 點摘要等我確認 → 更新或新建 `wiki/` 頁 → 更新 `wiki/index.md` → 在 `wiki/log.md` 追加紀錄。
- **Query（提問）**：先讀 `wiki/index.md` 找相關頁，回答時附上 `[[ ]]` 來源。
- **Lint（健康檢查）**：列出孤兒頁、斷掉的連結、同義標籤、互相矛盾的說法，只列清單、不直接大改。
- 寫作風格：繁體中文（台灣用語），專有名詞第一次出現附英文；指令用程式碼區塊並標語言（`cisco`、`bash`）。

---

## 6. 存檔規則（Git）

- **一個 commit 只做一件事**。例如「新增一篇文章」和「修改首頁」是兩個 commit。
- commit 說明**用中文**，寫清楚**改了什麼、為什麼改**：
  ```
  git commit -m "新增文章：OSPF 筆記" -m "為什麼：整理 12/15 路由課的 OSPF 區域與 LSA 概念"
  ```
- 只 `git add` 這次相關的檔案，不要一律 `git add -A`。
- **改壞了用 `git revert <commit>` 回去，不要刪掉紀錄重來**（禁止 `git reset --hard`、`git push --force`、改寫歷史）。
- **push 前先告訴我**：列出這次要 push 的 commit（`git log origin/main..HEAD --oneline`），等我同意才 push。
