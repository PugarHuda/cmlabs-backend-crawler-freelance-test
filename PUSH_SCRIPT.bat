@echo off
REM Script untuk Push ke GitHub (Windows)
REM Jalankan dengan: PUSH_SCRIPT.bat

echo.
echo ============================================================
echo           PUSH TO GITHUB - AUTOMATED SCRIPT
echo ============================================================
echo.

set /p GITHUB_USERNAME="Masukkan GitHub username Anda: "

if "%GITHUB_USERNAME%"=="" (
    echo ERROR: Username tidak boleh kosong!
    pause
    exit /b 1
)

echo.
echo Repository yang akan dibuat:
echo    https://github.com/%GITHUB_USERNAME%/cmlabs-backend-crawler-freelance-test
echo.

set /p REPO_CREATED="Apakah Anda sudah membuat repository di GitHub? (y/n): "

if /i not "%REPO_CREATED%"=="y" (
    echo.
    echo Silakan buat repository dulu:
    echo    1. Buka: https://github.com/new
    echo    2. Repository name: cmlabs-backend-crawler-freelance-test
    echo    3. Visibility: Public
    echo    4. Jangan centang apapun
    echo    5. Klik 'Create repository'
    echo.
    pause
)

echo.
echo Memulai push ke GitHub...
echo.

REM Check if remote already exists
git remote | findstr "origin" >nul 2>&1
if %errorlevel% equ 0 (
    echo Remote 'origin' sudah ada, menghapus...
    git remote remove origin
)

REM Add remote
echo Menambahkan remote origin...
git remote add origin https://github.com/%GITHUB_USERNAME%/cmlabs-backend-crawler-freelance-test.git

if %errorlevel% neq 0 (
    echo ERROR: Gagal menambahkan remote!
    pause
    exit /b 1
)

REM Rename branch to main
echo Mengubah branch ke main...
git branch -M main

REM Push to GitHub
echo Pushing ke GitHub...
echo.
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ============================================================
    echo                    PUSH BERHASIL!
    echo ============================================================
    echo.
    echo Repository Anda:
    echo    https://github.com/%GITHUB_USERNAME%/cmlabs-backend-crawler-freelance-test
    echo.
    echo Submit link ini ke Google Form yang disediakan cmlabs
    echo.
) else (
    echo.
    echo ERROR: Push gagal!
    echo.
    echo Troubleshooting:
    echo    1. Pastikan repository sudah dibuat di GitHub
    echo    2. Pastikan Anda sudah login (git config user.name ^& user.email)
    echo    3. Jika diminta password, gunakan Personal Access Token (PAT)
    echo.
    echo Cara membuat PAT:
    echo    1. Buka: https://github.com/settings/tokens
    echo    2. Generate new token (classic)
    echo    3. Pilih scope: repo
    echo    4. Copy token dan gunakan sebagai password
    echo.
)

pause
