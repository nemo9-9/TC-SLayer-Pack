@echo off
color F0
chcp 65001 >nul
title Отключение мусорных служб и задач планировщика. ™SLayer

:: Если этот батник запущен без прав администратора, то перезапуск этого батника с запросом прав администратора, учитывая 2 аргумента запуска, если есть.
reg query "HKU\S-1-5-19\Environment" >nul 2>&1 & cls
@if "%Errorlevel%" NEQ "0" PowerShell.exe -WindowStyle Hidden -NoProfile -NoLogo -Command "Start-Process -Verb RunAS -WindowStyle Hidden -FilePath '%0' -ArgumentList '%1 %2'"&cls&exit

REM @echo.
REM @echo 	Отключение мусорных служб Intel, Click-to-Run (SxS)...
REM @echo 	Причина: обновление драйверов, браузеров и запуск офиса
REM @echo.
REM @pause


:: Service for Intel(R) Graphics Command Center
sc config "igccservice" start= disabled
:: Service for Intel(R) HD Graphics Control Panel
sc config "igfxCUIService2.0.0.0" start= disabled

sc config "Intel(R) Capability Licensing Service TCP IP Interface" start= disabled
sc config "Intel(R) TPM Provisioning Service" start= disabled

:: Intel(R) Content Protection HECI Service - enables communication with the Content Protection FW
sc config "cphs" start= disabled
:: Intel(R) Content Protection HDCP Service - enables communication with Content Protection HDCP HW
sc config "cplspcon" start= disabled

:: Intel(R) Dynamic Tuning Technology Telemetry Service
sc config "dptftcs" start= disabled

:: Intel(R) Dynamic Application Loader Host Interface Service - Allows applications to access the local Intel (R) DAL
sc config "jhi_service" start= disabled
:: Intel(R) Innovation Platform Framework Service
sc config "ipfsvc" start= disabled
:: Intel(R) Management and Security Application Local Management Service - Provides OS-related Intel(R) ME functionality
sc config "LMS" start= disabled
:: Intel(R) Management Engine WMI Provider Registration/WMIRegistrationService
sc config "WMIRegistrationService" start= disabled

:: Intel(R) Rapid Storage Technology Management Service от Intel Corporation
:: RPC endpoint service which allows communication between driver and Windows Store Application
sc config "RstMwService" start= disabled

:: Intel(R) Wireless Bluetooth(R) iBtSiva Service
:: По умолчанию тип запуска установлен на Авто "Start"=dword:00000001
sc config "ibtsiva" start= demand

:: Microsoft Office Click-to-Run (SxS) от Microsoft Corporation
:: Эта служба управляет координацией ресурсов, фоновой потоковой передачей и системной интеграцией продуктов Microsoft Office, а также их обновлений.
:: Она должна быть запущена во время начальной установки программ Microsoft Office по сети, их использования и всех последующих обновлений
:: По умолчанию тип запуска установлен на Авто "Start"=dword:00000001
sc config "ClickToRunSvc" start= demand

sc config "NVDisplay.ContainerLocalSystem" start= demand

sc config "AppXSvc" start= disabled
sc config "CameraEventService" start= demand
sc config "esifsvc" start= demand
sc config "FontCache" start= disabled
sc config "IntelAudioService" start= demand
sc config "RtkAudioUniversalService" start= demand
sc config "SbieSvc" start= demand
sc config "SynTPEnhService" start= demand
sc config "TrustedInstaller" start= disabled

sc config "Spooler" start= disabled
sc stop "Spooler" && del /q /f "%systemroot%\System32\spool\PRINTERS\*.*"

sc stop "AppXSvc"
sc stop "BTAGService"
sc stop "CameraEventService"
sc stop "ClickToRunSvc"
sc stop "cphs"
sc stop "cplspcon"
sc stop "dptftcs"
sc stop "esifsvc"
sc stop "FontCache"
sc stop "ibtsiva"
sc stop "igccservice"
sc stop "igfxCUIService2.0.0.0"
sc stop "IntelAudioService"
sc stop "Intel(R) Capability Licensing Service TCP IP Interface"
sc stop "Intel(R) TPM Provisioning Service"
sc stop "IpfSvc"
sc stop "jhi_service"
sc stop "LanmanWorkstation"
sc stop "LMS"
sc stop "msiserver"
sc stop "NVDisplay.ContainerLocalSystem"
sc stop "RstMwService"
sc stop "RtkAudioUniversalService"
sc stop "SbieSvc"
sc stop "sppsvc"
sc stop "SynTPEnhService"
sc stop "TrustedInstaller"
sc stop "WMIRegistrationService"

:: Удаление навязчивых задач планировщика
schtasks /delete /tn "\Microsoft\Office\Office Automatic Updates 2.0" /f
schtasks /delete /tn "\Microsoft\Office\Office ClickToRun Service Monitor" /f
schtasks /delete /tn "\Microsoft\Office\Office Feature Updates" /f
schtasks /delete /tn "\Microsoft\Office\Office Feature Updates Logon" /f
schtasks /delete /tn "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /f
schtasks /delete /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /f
schtasks /delete /tn "\Microsoft\Office\Office Performance Monitor" /f
schtasks /delete /tn "\Microsoft\Office" /f
schtasks /change /tn "Microsoft\Office\OfficeTelemetry\AgentFallBack2016" /f
schtasks /change /tn "Microsoft\Office\OfficeTelemetry\OfficeTelemetryAgentLogOn2016" /f
schtasks /change /tn "Microsoft\Office\OfficeTelemetryAgentFallBack" /f
schtasks /change /tn "Microsoft\Office\OfficeTelemetryAgentLogOn" /f
schtasks /change /tn "Microsoft\Office\Office 15 Subscription Heartbeat" /f
del /F /Q C:\Windows\System32\CompatTelRunner.exe
del /F /Q C:\Windows\System32\mobsync.exe

schtasks /delete /tn "\Mozilla\Firefox Background Update CED78FF8C0179F27" /f
schtasks /delete /tn "\Mozilla\Firefox Default Browser Agent CED78FF8C0179F27" /f
schtasks /delete /tn "\Mozilla" /f
schtasks /delete /tn "Opera GX scheduled assistant Autoupdate 1644529434" /f
schtasks /delete /tn "OneDrive Per-Machine Standalone Update Task" /f
schtasks /delete /tn "\NCH Software\VideoPadCacheDeleteAll" /f
schtasks /delete /tn "\NCH Software\WavePadDowngrade" /f
schtasks /delete /tn "\NCH Software" /f

rd /s /q "%WINDIR%\System32\Tasks\Microsoft\Office\" "%WINDIR%\System32\Tasks\Mozilla\" "%WINDIR%\System32\Tasks\NCH Software\"
del /f /q  "%WINDIR%\System32\Tasks\Opera*"
del /f /q  "%WINDIR%\System32\Tasks\OneDrive*"

reg add HKLM\SYSTEM\CurrentControlSet\Services\AppXSvc /v Start /t reg_dword /d 4 /f

taskkill /f /im explorer.exe
start explorer.exe
