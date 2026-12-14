@echo off
chcp 65001 >nul
cd /d "%~dp0"
set LOG="%~dp0install.log"
echo START %date% %time% > %LOG%
echo ==========================================
echo   網工班學習歷程：首次安裝
echo ==========================================
where node >nul 2>nul
if errorlevel 1 (
  echo FAIL: node not installed >> %LOG%
  echo [X] 找不到 Node.js，請先到 https://nodejs.org 安裝 LTS 版
  pause
  exit /b 1
)
where git >nul 2>nul
if errorlevel 1 (
  echo FAIL: git not installed >> %LOG%
  echo [X] 找不到 Git，請先到 https://git-scm.com/downloads 安裝
  pause
  exit /b 1
)
for /f "delims=" %%v in ('node -v') do echo OK: node %%v >> %LOG%
if not exist ".git\" (
  if exist "repo.bundle" (
    echo [1/3] 從 repo.bundle 建立 Git 紀錄與網站檔案 ...
    git init -q -b main >> %LOG% 2>&1
    git fetch -q repo.bundle main >> %LOG% 2>&1
    git checkout -q -f -B main FETCH_HEAD >> %LOG% 2>&1
  )
)
git config core.fileMode false
git config user.name >nul 2>nul || git config user.name "katy314"
git config user.email >nul 2>nul || git config user.email "katy314@users.noreply.github.com"
if not exist "package.json" (
  echo FAIL: restore >> %LOG%
  echo [X] 還原失敗，請把這個視窗截圖給 Claude
  pause
  exit /b 1
)
echo OK: files >> %LOG%
echo [2/3] 安裝套件（約 1 分鐘）...
call npm ci >> %LOG% 2>&1
if errorlevel 1 (
  echo FAIL: npm ci >> %LOG%
  echo [X] 套件安裝失敗，請把這個視窗截圖給 Claude
  pause
  exit /b 1
)
echo OK: npm ci >> %LOG%
echo [3/3] 安裝 Quartz 外掛 ...
call npx quartz plugin install >> %LOG% 2>&1
if errorlevel 1 (
  echo FAIL: plugin install >> %LOG%
  echo [X] 外掛安裝失敗，請把這個視窗截圖給 Claude
  pause
  exit /b 1
)
echo OK: plugin install >> %LOG%
echo DONE >> %LOG%
echo.
echo 安裝完成！（沒有上傳任何東西到 GitHub）
timeout /t 8
