@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0"
title Publish to GitHub

rem Commits and pushes this project. Never force-pushes, deletes branches or edits Git settings.

where git >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Git is not installed or not on PATH. Get it from https://git-scm.com
  goto fail
)

if exist ".git" goto haverepo
echo This folder is not a Git repository yet.
set "OK="
set /p "OK=Create one here with a branch named main? (y/n): "
if /i not "%OK%"=="y" (
  echo Cancelled. Nothing was changed.
  goto end
)
git init
if errorlevel 1 goto fail
git symbolic-ref HEAD refs/heads/main
if errorlevel 1 goto fail


:haverepo
set "NEWREMOTE="

set "BRANCH="
for /f "delims=" %%b in ('git symbolic-ref --quiet --short HEAD 2^>nul') do set "BRANCH=%%b"
if not defined BRANCH (
  echo [ERROR] No branch is checked out.
  goto fail
)

set "REMOTE="
for /f "delims=" %%r in ('git remote get-url origin 2^>nul') do set "REMOTE=%%r"
if defined REMOTE goto haveremote
echo No GitHub address is configured yet.
echo Create an empty repository on https://github.com/new without a README, then paste its address.
set /p "REMOTE=Repository address (https://github.com/...): "
if not defined REMOTE (
  echo [ERROR] An address is required.
  goto fail
)
git remote add origin "%REMOTE%"
if errorlevel 1 (
  echo [ERROR] The address could not be saved.
  goto fail
)
set "NEWREMOTE=1"

:haveremote

echo Folder: %CD%
echo Branch: %BRANCH%
echo Remote: %REMOTE%
echo.

echo Checking GitHub for newer commits...
git fetch origin
if errorlevel 1 (
  echo [ERROR] Could not reach the remote. Check your connection and GitHub sign-in.
  if defined NEWREMOTE git remote remove origin
  goto fail
)
set "BEHIND=0"
git rev-parse --verify --quiet "refs/remotes/origin/%BRANCH%" >nul
if not errorlevel 1 for /f %%n in ('git rev-list --count "HEAD..origin/%BRANCH%"') do set "BEHIND=%%n"
if not "%BEHIND%"=="0" (
  echo [STOPPED] GitHub has %BEHIND% commit^(s^) that this folder does not have.
  echo Bring them in with "git pull" first, then run this file again.
  goto fail
)

echo.
echo Changes:
git status --short
echo.

set "DIRTY="
for /f "delims=" %%s in ('git status --porcelain') do set "DIRTY=1"
if not defined DIRTY (
  echo No new changes to commit.
  goto push
)

echo To publish these changes, type a short message about them and press Enter.
echo Example: Redesign portfolio
echo To cancel, press Enter without typing anything.
echo.

:ask
set "MSG="
set /p "MSG=Commit message: "
if not defined MSG goto cancelled
setlocal EnableDelayedExpansion
set "SHORT="
for %%w in (y yes n no) do if /i "!MSG!"=="%%w" set "SHORT=1"
if defined SHORT (
  endlocal
  echo Please type a message that describes the change.
  goto ask
)
endlocal

git add -A
if errorlevel 1 (
  echo [ERROR] git add failed.
  goto fail
)

set "RISKY="
for /f "delims=" %%f in ('git diff --cached --name-only --diff-filter=d -- "*.env" "*.env.*" "*.pem" "*.key" "*.pfx" "*.p12" "*id_rsa*" "*credentials.json" ":(exclude)*.env.example"') do (
  echo   %%f
  set "RISKY=1"
)
if defined RISKY (
  echo [STOPPED] The files above may contain secrets. Unstaging everything.
  git reset --quiet
  goto fail
)

set "MSGFILE=%TEMP%\publish-msg-%RANDOM%%RANDOM%.txt"
setlocal EnableDelayedExpansion
>"!MSGFILE!" echo(!MSG!
endlocal
git commit -F "%MSGFILE%"
set "RC=%ERRORLEVEL%"
del "%MSGFILE%" >nul 2>&1
if not "%RC%"=="0" (
  echo [ERROR] The commit failed. See the message above.
  goto fail
)

:push
echo.
echo Pushing to %BRANCH%...
git push origin "%BRANCH%"
if errorlevel 1 (
  echo [ERROR] The push failed. Your commit is safe on this computer. Nothing was overwritten.
  goto fail
)
echo.
echo [SUCCESS] Published %BRANCH% to %REMOTE%
goto end

:cancelled
echo.
echo [CANCELLED] Nothing was committed or published.
pause
exit /b 1

:fail
echo.
echo [NOT PUBLISHED] The live site has not changed.
pause
exit /b 1

:end
pause
exit /b 0
