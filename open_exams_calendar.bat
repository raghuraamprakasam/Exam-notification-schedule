@echo off
title Government Exam Calendar - Import
echo ===========================================
echo   Government Exam Calendar for Statistics Students
echo ===========================================
echo.
echo This will import 37 exam dates into your calendar.
echo.
echo Choose your calendar app:
echo.
echo [1] Microsoft Outlook (installed)
echo [2] Windows Calendar (built-in)
echo [3] Google Calendar (open CSV file)
echo.
set /p choice="Enter 1, 2, or 3: "

if "%choice%"=="1" (
    echo.
    echo Opening with Outlook...
    taskkill /f /im outlook.exe >nul 2>nul
    timeout /t 2 >nul
    start "" "C:\visual studio codings\exams\all_exams.ics"
    echo.
    echo When Outlook opens, click "Import" to add to your calendar.
    echo Events will appear with reminders 10 days before each close date.
)

if "%choice%"=="2" (
    echo.
    echo Opening with Windows Calendar...
    start shell:AppsFolder\microsoft.windowscommunicationsapps_8wekyb3d8bbwe!microsoft.windowslive.calendar
    echo.
    echo In Calendar app, go to Settings ^> Import from .ics
    echo Select: C:\visual studio codings\exams\all_exams.ics
)

if "%choice%"=="3" (
    echo.
    echo Opening CSV file for Google Calendar...
    echo.
    echo Steps for Google Calendar:
    echo 1. Go to calendar.google.com
    echo 2. Settings ^> Import ^& Export
    echo 3. Select: all_exams.csv
    echo 4. Click Import
    echo.
    start "" "C:\visual studio codings\exams\all_exams.csv"
)

echo.
pause
