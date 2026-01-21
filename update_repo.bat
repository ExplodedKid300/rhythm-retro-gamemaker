@echo off
echo ==============================================
echo     GitHub Auto-Updater for GameMaker Project
echo ==============================================
echo.

:: Ask for a commit message
set /p msg="Enter commit message: "

:: Run the Git update commands
git add .
git commit -m "%msg%"
git push

echo.
echo ==============================================
echo Update complete!
pause
