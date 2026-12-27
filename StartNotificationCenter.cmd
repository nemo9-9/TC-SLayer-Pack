::@echo off
@chcp 65001 >nul:
color F0
title Включение Центра Уведомлений Windows. ™SLayer
:: Если этот батник запущен без прав администратора, то перезапуск этого батника с запросом прав администратора, учитывая 2 аргумента запуска, если есть.
reg query "HKU\S-1-5-19\Environment" >nul 2>&1 & cls
if "%Errorlevel%" NEQ "0" PowerShell.exe -WindowStyle Hidden -NoProfile -NoLogo -Command "Start-Process -Verb RunAS -WindowStyle Hidden -FilePath '%0' -ArgumentList '%1 %2'"&cls&exit

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t reg_dword /d 0 /f
reg add "HKCU\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t reg_dword /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Shell\ActionCenter\Quick Actions" /v "PinnedQuickActionSlotCount" /t reg_dword /d 4 /f

for /f %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "WpnUserService" ^| find /i "WpnUserService"') do (reg add "%%I" /v "Start" /t reg_dword /d 2 /f )
for /f "tokens=5 delims=\" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "WpnUserService_" ^| find /i "WpnUserService_"') do ( sc start %%I )

exit /b
