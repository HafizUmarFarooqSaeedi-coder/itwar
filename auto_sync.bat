@echo off
title EldersHive GitHub Auto-Sync
color 0A
echo =======================================================
echo    EldersHive - Auto GitHub Sync is Running...
echo    تبدیلیاں خودبخود گٹ ہب پر اپلوڈ ہو رہی ہیں۔
echo    براہ کرم اس ونڈو کو کھلا رہنے دیں۔ (Keep this window open)
echo =======================================================

:loop
:: Add all changes
git add .

:: Commit only if there are changes
git commit -m "Auto Update: %date% %time%" -q >nul 2>&1

:: Push to GitHub
git push -q >nul 2>&1

:: Wait for 10 seconds before the next check
timeout /t 10 /nobreak >nul
goto loop
