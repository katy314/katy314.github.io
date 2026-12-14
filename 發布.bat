@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==========================================
echo   網工班學習歷程：存檔並發布 content 文章
echo ==========================================
echo.
echo [1] 這次 content 裡變動的檔案：
git status --short content
echo.
set "WHAT="
set "WHY="
set /p "WHAT=[2] 改了什麼（例：新增文章：OSPF 筆記）："
if "%WHAT%"=="" (
  echo 沒有輸入說明，已取消。
  pause
  exit /b 1
)
set /p "WHY=[3] 為什麼改（例：整理 12/15 路由課內容）："
if "%WHY%"=="" set "WHY=未填寫"
git config core.fileMode false
git config user.name >nul 2>nul || git config user.name "katy314"
git config user.email >nul 2>nul || git config user.email "katy314@users.noreply.github.com"
git add content
git commit -m "%WHAT%" -m "為什麼：%WHY%"
if errorlevel 1 (
  echo 沒有可以存檔的變動。
  pause
  exit /b 1
)
echo.
echo [4] 這次要上傳的 commit：
git log origin/main..HEAD --oneline 2>nul
echo.
set "OK="
set /p "OK=[5] 確定上傳到 GitHub 並更新網站？輸入 Y 確定："
if /i not "%OK%"=="Y" (
  echo 已存檔在本機，沒有上傳。之後再執行一次即可上傳。
  pause
  exit /b 0
)
git push
if errorlevel 1 (
  echo [X] 上傳失敗，請把這個視窗截圖給 Claude
  pause
  exit /b 1
)
echo.
echo 完成！約 1-2 分鐘後網站更新：https://katy314.github.io
pause
