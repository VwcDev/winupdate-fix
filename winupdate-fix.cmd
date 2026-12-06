@echo off
setlocal EnableExtensions

:: winupdate-fix.cmd
:: Resets Windows Update when it's stuck downloading, fails with
:: 0x80070002 / 0x8024xxxx, or sits at 0%% forever.
:: Stops the update services, renames the cache folders (old ones
:: are kept as *.old so nothing is lost), and starts them again.

net session >nul 2>&1 || (
    echo run as administrator
    exit /b 1
)

echo This resets the Windows Update cache. Update history in Settings
echo will look empty afterwards - that's expected.
set /p "ok=continue? [y/N] "
if /i not "%ok%"=="y" exit /b 0

set "SVC=wuauserv bits cryptsvc msiserver"

echo [1/4] stopping services
for %%s in (%SVC%) do net stop %%s /y >nul 2>&1

echo [2/4] renaming cache folders
for %%f in ("%SystemRoot%\SoftwareDistribution" "%SystemRoot%\System32\catroot2") do (
    if exist "%%~f.old" rd /s /q "%%~f.old" >nul 2>&1
    if exist "%%~f" ren "%%~f" "%%~nxf.old" >nul 2>&1 || echo     couldn't rename %%~f - a service may still be running
)

echo [3/4] re-registering BITS / update dlls
for %%d in (atl.dll urlmon.dll mshtml.dll wuapi.dll wuaueng.dll wups.dll wups2.dll qmgr.dll) do regsvr32 /s %%d >nul 2>&1

echo [4/4] starting services
for %%s in (%SVC%) do net start %%s >nul 2>&1

echo.
echo done. open Settings ^> Windows Update and check for updates.
echo old caches: %SystemRoot%\SoftwareDistribution.old ^(delete later if all is well^)
exit /b 0
