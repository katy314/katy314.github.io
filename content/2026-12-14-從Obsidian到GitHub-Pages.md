---
title: 從 Obsidian 到 GitHub Pages：一篇文章怎麼變成網頁
date: 2026-12-14
updated: 2026-12-14
type: post
tags:
  - 學習歷程
  - 工具/Obsidian
  - 工具/Git
draft: false
---

今天把這個部落格架起來了。這篇記下整個流程的概念：**人 → Obsidian 寫部落格 → GitHub 儲存庫 → GitHub Pages 網頁**。

## 一張圖看懂

```mermaid
flowchart LR
  A[人<br>決定寫什麼] --> B[Obsidian<br>寫部落格]
  B -->|git push| C[GitHub<br>儲存庫 Repository]
  C -->|GitHub Actions<br>Quartz 轉 HTML| D[GitHub Pages<br>網頁]
```

文字版：

> 人 → Obsidian（寫 Markdown）→ GitHub 儲存庫（Git 版本控制）→ GitHub Pages（網頁）

## 1. 人：決定要寫什麼

一切從自己開始。上課的筆記、實作卡住的地方、新學到的概念，都是素材。

我把內容分成兩種：

- **文章**（像這篇）：記錄「某一天學到什麼」
- **wiki 頁**：記錄「這個東西是什麼」，例如 Git、Quartz（wiki 只留在自己電腦上整理，不公開）

文章提到概念就連到 wiki 頁，wiki 頁底下會自動出現「反向連結」，這就是 LLM Wiki 用 **文章、標籤、引用** 互相管理的方式。

## 2. Obsidian：在本機寫部落格

Obsidian 是本機的筆記軟體，檔案就是一般的 **Markdown**（`.md`）文字檔。

寫作時會用到：

| 寫法 | 作用 |
| --- | --- |
| `[[頁名]]` | 引用：連到另一頁 |
| `tags: 網路/L2` | 標籤：分類，網站會自動產生標籤頁 |
| `draft: true` | 草稿：不會發布，可以慢慢重新審查 |

好處是**檔案在自己電腦上**，沒有網路也能寫，寫完可以先在本機預覽（`npx quartz build --serve` → `localhost:8080`），確認沒問題再發布。

## 3. GitHub 儲存庫：用 Git 做版本控制

寫好的檔案要送到 GitHub 的**儲存庫（Repository）**，靠的是 Git。

Git 的概念是四個區域：

```
工作區 ──git add──> 暫存區 ──git commit──> 本機儲存庫 ──git push──> GitHub 儲存庫
```

發一篇文其實就是三個指令：

```bash
git add -A                      # 把改過的檔案放進暫存區
git commit -m "新增文章"         # 存成一個版本
git push                        # 送上 GitHub
```

每次 commit 都是一個版本，寫壞了可以退回去，這就是**版本控制**。

## 4. GitHub Pages：變成網頁

檔案推上 GitHub 之後，會自動發生兩件事：

1. **GitHub Actions** 啟動，用 Quartz 把 Markdown 轉成 HTML 網頁（連結、標籤頁、搜尋、關係圖都是這時產生的）
2. **GitHub Pages** 把轉好的網頁放上網路

大約 1–2 分鐘後，就能在 `https://katy314.github.io/` 看到文章。

## 今天踩到的坑

- 電腦沒裝 **Node.js** 和 **Git**，要先安裝才能跑 Quartz 和推送
- 含中文檔名的 zip 在 Windows 解壓縮失敗（檔名編碼問題）
- GitHub **不能用密碼 push**，要在瀏覽器按授權（Git Credential Manager）
- 第一次部署失敗，因為 **Settings → Pages → Source** 還沒改成 **GitHub Actions**

## 小結

| 階段 | 工具 | 做什麼 |
| --- | --- | --- |
| 人 | 自己 | 決定內容、審稿 |
| 寫部落格 | Obsidian | 寫 Markdown，用標籤和引用管理文章 |
| 儲存庫 | Git + GitHub | 版本控制、備份、同步 |
| 網頁 | GitHub Actions + Quartz + GitHub Pages | 轉成 HTML 並發布 |
