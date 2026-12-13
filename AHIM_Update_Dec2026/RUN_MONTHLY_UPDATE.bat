@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title AHIM monthly update
echo.
echo  ================================================
echo   AHIM monthly update
echo  ================================================
echo.

where python >nul 2>nul
if errorlevel 1 (
  echo  Python is not installed.
  echo  Install it from https://www.python.org/downloads/
  echo  and TICK "Add python.exe to PATH" during installation. Then run this file again.
  pause & exit /b 1
)

echo  [1/5] Checking Python packages...
python -m pip install --quiet --disable-pip-version-check pandas openpyxl
if errorlevel 1 ( echo  Could not install pandas/openpyxl. Check internet access. & pause & exit /b 1 )

set "CM="
for %%f in ("inputs\CM_Monthly_Report*.xlsx") do set "CM=%%~f"
if "!CM!"=="" (
  echo  No CM workbook found.
  echo  Copy your CM Monthly Report into the "inputs" folder.
  echo  Its name must start with CM_Monthly_Report, for example CM_Monthly_Report_Oct2026.xlsx
  pause & exit /b 1
)
echo  CM workbook: !CM!

set "EXTRA="
if exist "my_data\UT_Register.xlsx" set "EXTRA="my_data\UT_Register.xlsx""
for %%f in ("inputs\AHIM_Inputs*.xlsx") do (
  set "EXTRA=!EXTRA! "%%~f""
  echo  AHIM inputs: %%~nxf
)
for %%f in ("inputs\AHIM_Records*.xlsx") do (
  set "EXTRA=!EXTRA! "%%~f""
  echo  Records input: %%~nxf
)
for %%f in ("inputs\Pronto_WO*.xlsx") do (
  set "EXTRA=!EXTRA! "%%~f""
  echo  Pronto WO export: %%~nxf
)
for %%f in ("inputs\Vessels*.xlsx") do (
  set "EXTRA=!EXTRA! "%%~f""
  echo  Vessel inspection file: %%~nxf
)

if not exist "my_data\AHIM_Data.xlsx" ( echo  my_data\AHIM_Data.xlsx is missing. & pause & exit /b 1 )

echo.
echo  Close AHIM_Data.xlsx in Excel before continuing.
pause

for /f %%t in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmm"') do set "TS=%%t"
copy /y "my_data\AHIM_Data.xlsx" "backups\AHIM_Data_!TS!.xlsx" >nul
echo  [2/5] Backup saved: backups\AHIM_Data_!TS!.xlsx

echo  [3/5] Importing...
python tools\scripts\import_cm_workbook.py "!CM!" "my_data\AHIM_Data.xlsx" !EXTRA!
if errorlevel 1 ( echo  Import failed: see the message above. Your previous file is in the backups folder. & pause & exit /b 1 )

echo  [4/5] Checking data quality...
python tools\scripts\validate_data.py "my_data\AHIM_Data.xlsx"
if errorlevel 1 ( echo. & echo  ERRORS found: fix them in the source files and run again. & pause & exit /b 1 )

echo  [5/5] Building the offline dashboard...
python tools\scripts\build_standalone.py "my_data\AHIM_Data.xlsx" "my_data\AHIM_Dashboard_offline.html"

echo.
echo  Done.
echo   - Review the Import_Review sheet and the Commentary sheet in my_data\AHIM_Data.xlsx
echo   - The offline dashboard opens now: email it to management, or use "Open workbook" on the online dashboard
start "" "my_data\AHIM_Dashboard_offline.html"
pause
