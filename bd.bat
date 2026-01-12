@echo off
chcp 65001 >nul
setlocal EnableExtensions DisableDelayedExpansion

:: ====================================================================================
:: Windows Defender Remover
:: Author: Akin Karadas
:: Contact: aknkrds@hotmail.com
:: License: All rights reserved by Akin Karadas.
:: ====================================================================================

:: ------------------------------------------------------------------------------------
:: Environment Check (WinPE)
:: ------------------------------------------------------------------------------------
wpeutil /? >nul 2>&1
if %errorLevel% equ 0 goto WinPE_OK

color c
cls
echo(
echo ====================================================================================
echo [ERROR] This script MUST be run in Windows Recovery Mode (WinPE).
echo(
echo You are currently running in standard Windows or a non-WinPE environment.
echo System files cannot be deleted while Windows is running.
echo(
echo Please boot from: Advanced Startup -^> Troubleshoot -^> Advanced -^> Command Prompt
echo ====================================================================================
echo(
pause
exit /b 1

:WinPE_OK

:LanguageSelect
cls
color 1f
echo.
echo ====================================================================================
echo   SELECT LANGUAGE / DIL SECIMI
echo ====================================================================================
echo   1. English
echo   2. Türkçe
echo   3. Français
echo   4. Deutsch
echo   5. العربية (Arabic)
echo   6. 日本語 (Japanese)
echo   7. 한국어 (Korean)
echo ====================================================================================
echo.
set "lang="
set /p "lang=Select Language (1-7): "

if "%lang%"=="1" goto LangEN
if "%lang%"=="2" goto LangTR
if "%lang%"=="3" goto LangFR
if "%lang%"=="4" goto LangDE
if "%lang%"=="5" goto LangAR
if "%lang%"=="6" goto LangJA
if "%lang%"=="7" goto LangKO
goto LanguageSelect

:: ------------------------------------------------------------------------------------
:: ENGLISH
:: ------------------------------------------------------------------------------------
:LangEN
set "msg_warn1_1=WARNING - STEP 1/3"
set "msg_warn1_2=This script will PERMANENTLY remove Windows Defender."
set "msg_warn1_3=Once deleted, it CANNOT be reinstalled without reinstalling Windows."
set "msg_prompt=Do you want to proceed? (Y/N): "
set "msg_warn2_1=WARNING - STEP 2/3"
set "msg_warn2_2=You are stripping essential security features."
set "msg_warn2_3=The author (Akin Karadas) provides this tool 'as is' without warranty."
set "msg_warn3_1=WARNING - STEP 3/3"
set "msg_warn3_2=You accept FULL RESPONSIBILITY for any system instability."
set "msg_warn3_3=Final confirmation."
set "msg_init=Initialization..."
set "msg_reg=Modifying registry..."
set "msg_files=Removing files..."
set "msg_sxs=Cleaning Component Store..."
set "msg_done=SUCCESS! Windows Defender has been completely removed."
set "msg_restart=Press any key to restart your system."
set "msg_abort=Operation Cancelled by User."
goto WarningPhase

:: ------------------------------------------------------------------------------------
:: TURKISH
:: ------------------------------------------------------------------------------------
:LangTR
set "msg_warn1_1=UYARI - ADIM 1/3"
set "msg_warn1_2=Bu işlem Windows Defender'ı KALICI OLARAK silecektir."
set "msg_warn1_3=Silindikten sonra Windows yeniden kurulmadan geri getirilemez."
set "msg_prompt=Devam etmek istiyor musunuz? (Y/N): "
set "msg_warn2_1=UYARI - ADIM 2/3"
set "msg_warn2_2=Temel güvenlik özelliklerini kaldırmak üzeresiniz."
set "msg_warn2_3=Yazar (Akin Karadas) bu aracı garanti vermeden sunar."
set "msg_warn3_1=UYARI - ADIM 3/3"
set "msg_warn3_2=Tüm sorumluluğu kabul ediyorsunuz."
set "msg_warn3_3=Son onay."
set "msg_init=Başlatılıyor..."
set "msg_reg=Kayıt defteri düzenleniyor..."
set "msg_files=Dosyalar siliniyor..."
set "msg_sxs=Bileşen deposu temizleniyor..."
set "msg_done=BAŞARILI! Windows Defender tamamen kaldırıldı."
set "msg_restart=Yeniden başlatmak için bir tuşa basın."
set "msg_abort=İşlem Kullanıcı Tarafından İptal Edildi."
goto WarningPhase

:: ------------------------------------------------------------------------------------
:: FRENCH
:: ------------------------------------------------------------------------------------
:LangFR
set "msg_warn1_1=ATTENTION - ETAPE 1/3"
set "msg_warn1_2=Ce script supprimera DEFINITIVEMENT Windows Defender."
set "msg_warn1_3=Une fois supprimé, il ne peut pas être réinstallé sans réinstaller Windows."
set "msg_prompt=Voulez-vous continuer? (Y/N): "
set "msg_warn2_1=ATTENTION - ETAPE 2/3"
set "msg_warn2_2=Vous supprimez des fonctions de sécurité essentielles."
set "msg_warn2_3=L'auteur (Akin Karadas) fournit cet outil sans garantie."
set "msg_warn3_1=ATTENTION - ETAPE 3/3"
set "msg_warn3_2=Vous acceptez l'entière RESPONSABILITE."
set "msg_warn3_3=Confirmation finale."
set "msg_init=Initialisation..."
set "msg_reg=Modification du registre..."
set "msg_files=Suppression des fichiers..."
set "msg_sxs=Nettoyage du magasin de composants..."
set "msg_done=SUCCES! Windows Defender a été complètement supprimé."
set "msg_restart=Appuyez sur une touche pour redémarrer."
set "msg_abort=Opération annulée par l'utilisateur."
goto WarningPhase

:: ------------------------------------------------------------------------------------
:: GERMAN
:: ------------------------------------------------------------------------------------
:LangDE
set "msg_warn1_1=WARNUNG - SCHRITT 1/3"
set "msg_warn1_2=Dieses Skript entfernt Windows Defender DAUERHAFT."
set "msg_warn1_3=Einmal gelöscht, kann es ohne Windows-Neuinstallation nicht wiederhergestellt werden."
set "msg_prompt=Möchten Sie fortfahren? (Y/N): "
set "msg_warn2_1=WARNUNG - SCHRITT 2/3"
set "msg_warn2_2=Sie entfernen wichtige Sicherheitsfunktionen."
set "msg_warn2_3=Der Autor (Akin Karadas) stellt dieses Tool ohne Garantie zur Verfügung."
set "msg_warn3_1=WARNUNG - SCHRITT 3/3"
set "msg_warn3_2=Sie übernehmen die VOLLE VERANTWORTUNG."
set "msg_warn3_3=Letzte Bestätigung."
set "msg_init=Initialisierung..."
set "msg_reg=Registry wird geändert..."
set "msg_files=Dateien werden entfernt..."
set "msg_sxs=Komponentenspeicher wird bereinigt..."
set "msg_done=ERFOLG! Windows Defender wurde vollständig entfernt."
set "msg_restart=Drücken Sie eine beliebige Taste zum Neustarten."
set "msg_abort=Vorgang vom Benutzer abgebrochen."
goto WarningPhase

:: ------------------------------------------------------------------------------------
:: ARABIC
:: ------------------------------------------------------------------------------------
:LangAR
set "msg_warn1_1=تحذير - الخطوة 1/3"
set "msg_warn1_2=سيقوم هذا البرنامج النصي بإزالة Windows Defender بشكل دائم."
set "msg_warn1_3=بمجرد الحذف، لا يمكن استعادته دون إعادة تثبيت Windows."
set "msg_prompt=هل تريد المتابعة؟ (Y/N): "
set "msg_warn2_1=تحذير - الخطوة 2/3"
set "msg_warn2_2=أنت تقوم بإزالة ميزات الأمان الأساسية."
set "msg_warn2_3=المؤلف (Akin Karadas) يوفر هذه الأداة 'كما هي' دون ضمان."
set "msg_warn3_1=تحذير - الخطوة 3/3"
set "msg_warn3_2=أنت تتحمل المسؤولية الكاملة عن أي عدم استقرار في النظام."
set "msg_warn3_3=التأكيد النهائي."
set "msg_init=جاري البدء..."
set "msg_reg=تعديل السجل..."
set "msg_files=جاري حذف الملفات..."
set "msg_sxs=تنظيف مخزن المكونات..."
set "msg_done=نجاح! تم حذف Windows Defender بالكامل."
set "msg_restart=اضغط على أي مفتاح لإعادة التشغيل."
set "msg_abort=تم إلغاء العملية من قبل المستخدم."
goto WarningPhase

:: ------------------------------------------------------------------------------------
:: JAPANESE
:: ------------------------------------------------------------------------------------
:LangJA
set "msg_warn1_1=警告 - ステップ 1/3"
set "msg_warn1_2=このスクリプトはWindows Defenderを完全に削除します。"
set "msg_warn1_3=削除後、Windowsを再インストールしない限り復元できません。"
set "msg_prompt=続行しますか？ (Y/N): "
set "msg_warn2_1=警告 - ステップ 2/3"
set "msg_warn2_2=重要なセキュリティ機能を削除しようとしています。"
set "msg_warn2_3=作者 (Akin Karadas) はこのツールを無保証で提供します。"
set "msg_warn3_1=警告 - ステップ 3/3"
set "msg_warn3_2=システムの不安定化に対する全責任を負うことに同意します。"
set "msg_warn3_3=最終確認。"
set "msg_init=初期化中..."
set "msg_reg=レジストリを変更中..."
set "msg_files=ファイルを削除中..."
set "msg_sxs=コンポーネントストアをクリーンアップ中..."
set "msg_done=成功！Windows Defenderは完全に削除されました。"
set "msg_restart=何かキーを押して再起動してください。"
set "msg_abort=ユーザーにより操作がキャンセルされました。"
goto WarningPhase

:: ------------------------------------------------------------------------------------
:: KOREAN
:: ------------------------------------------------------------------------------------
:LangKO
set "msg_warn1_1=경고 - 1/3 단계"
set "msg_warn1_2=이 스크립트는 Windows Defender를 영구적으로 제거합니다."
set "msg_warn1_3=삭제 후에는 Windows를 다시 설치하지 않으면 복구할 수 없습니다."
set "msg_prompt=계속하시겠습니까? (Y/N): "
set "msg_warn2_1=경고 - 2/3 단계"
set "msg_warn2_2=필수 보안 기능을 제거하고 있습니다."
set "msg_warn2_3=제작자 (Akin Karadas)는 이 도구에 대해 어떠한 보증도 하지 않습니다."
set "msg_warn3_1=경고 - 3/3 단계"
set "msg_warn3_2=시스템 불안정에 대한 모든 책임을 지는 데 동의합니다."
set "msg_warn3_3=최종 확인."
set "msg_init=초기화 중..."
set "msg_reg=레지스트리 수정 중..."
set "msg_files=파일 삭제 중..."
set "msg_sxs=구성 요소 저장소 정리 중..."
set "msg_done=성공! Windows Defender가 완전히 제거되었습니다."
set "msg_restart=재시작하려면 아무 키나 누르세요."
set "msg_abort=사용자에 의해 작업이 취소되었습니다."
goto WarningPhase


:: ------------------------------------------------------------------------------------
:: WARNING PHASE
:: ------------------------------------------------------------------------------------
:WarningPhase
cls
color 4f
echo.
echo ====================================================================================
echo %msg_warn1_1%
echo ====================================================================================
echo %msg_warn1_2%
echo %msg_warn1_3%
echo.
set "choice="
set /p "choice=%msg_prompt%"
if /i "%choice%" neq "Y" goto Abort

cls
echo.
echo ====================================================================================
echo %msg_warn2_1%
echo ====================================================================================
echo %msg_warn2_2%
echo %msg_warn2_3%
echo.
set "choice="
set /p "choice=%msg_prompt%"
if /i "%choice%" neq "Y" goto Abort

cls
echo.
echo ====================================================================================
echo %msg_warn3_1%
echo ====================================================================================
echo %msg_warn3_2%
echo %msg_warn3_3%
echo.
set "choice="
set /p "choice=%msg_prompt%"
if /i "%choice%" neq "Y" goto Abort

:: ------------------------------------------------------------------------------------
:: EXECUTION PHASE
:: ------------------------------------------------------------------------------------
cls
color 1f
echo [INFO] %msg_init%

:: Load Hives
echo [INFO] Loading Registry Hives...
reg load HKLM\SYS_TEMP C:\Windows\System32\config\SYSTEM >nul 2>&1
reg load HKLM\SOF_TEMP C:\Windows\System32\config\SOFTWARE >nul 2>&1
reg load HKLM\SEC_TEMP C:\Windows\System32\config\SECURITY >nul 2>&1
reg load HKLM\SAM_TEMP C:\Windows\System32\config\SAM >nul 2>&1

:: Registry Modifications
echo [INFO] %msg_reg%
reg add "HKLM\SYS_TEMP\ControlSet001\Services\WinDefend" /v Start /t REG_DWORD /d 4 /f >nul
reg add "HKLM\SYS_TEMP\ControlSet001\Services\SecurityHealthService" /v Start /t REG_DWORD /d 4 /f >nul
reg add "HKLM\SYS_TEMP\ControlSet001\Services\Sense" /v Start /t REG_DWORD /d 4 /f >nul
reg add "HKLM\SYS_TEMP\ControlSet001\Services\WdNisSvc" /v Start /t REG_DWORD /d 4 /f >nul
reg add "HKLM\SYS_TEMP\ControlSet001\Services\WdNisDrv" /v Start /t REG_DWORD /d 4 /f >nul
reg add "HKLM\SYS_TEMP\ControlSet001\Services\webthreatdefsvc" /v Start /t REG_DWORD /d 4 /f >nul
reg add "HKLM\SYS_TEMP\ControlSet001\Services\webthreatdefuserservice" /v Start /t REG_DWORD /d 4 /f >nul

reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender" /v ServiceKeepAlive /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender" /v PassiveMode /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableRealtimeMonitoring /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableBehaviorMonitoring /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableOnAccessProtection /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableScanOnRealtimeEnable /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableIOAVProtection /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Spynet" /v SpynetReporting /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOF_TEMP\Policies\Microsoft\Windows Defender\Spynet" /v SubmitSamplesConsent /t REG_DWORD /d 2 /f >nul
reg add "HKLM\SOF_TEMP\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Microsoft\Windows Defender" /v DisableRoutinelyTakingAction /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Microsoft\Windows Defender\Features" /v TamperProtection /t REG_DWORD /d 0 /f >nul

reg delete "HKLM\SOF_TEMP\Microsoft\Windows Defender\Exclusions" /f >nul 2>&1
reg delete "HKLM\SOF_TEMP\Microsoft\Windows Defender\Health" /f >nul 2>&1
reg delete "HKLM\SOF_TEMP\Microsoft\Windows Defender\Scan" /f >nul 2>&1
reg delete "HKLM\SOF_TEMP\Microsoft\Windows Defender\Threats" /f >nul 2>&1

:: File Ownership & Deletion
echo [INFO] %msg_files%
takeown /f "C:\Program Files\Windows Defender" /r /d y >nul
icacls "C:\Program Files\Windows Defender" /grant administrators:F /t /c >nul
takeown /f "C:\Program Files\Windows Defender Advanced Threat Protection" /r /d y >nul
icacls "C:\Program Files\Windows Defender Advanced Threat Protection" /grant administrators:F /t /c >nul
takeown /f "C:\ProgramData\Microsoft\Windows Defender" /r /d y >nul
icacls "C:\ProgramData\Microsoft\Windows Defender" /grant administrators:F /t /c >nul
takeown /f "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection" /r /d y >nul
icacls "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection" /grant administrators:F /t /c >nul
takeown /f "C:\ProgramData\Microsoft\Windows Security Health" /r /d y >nul
icacls "C:\ProgramData\Microsoft\Windows Security Health" /grant administrators:F /t /c >nul

cd /d "C:\Program Files"
rd /s /q "Windows Defender" >nul 2>&1
rd /s /q "Windows Defender Advanced Threat Protection" >nul 2>&1

cd /d "C:\ProgramData\Microsoft"
rd /s /q "Windows Defender" >nul 2>&1
rd /s /q "Windows Defender Advanced Threat Protection" >nul 2>&1
rd /s /q "Windows Security Health" >nul 2>&1
rd /s /q "Windows Defender Platform" >nul 2>&1

cd /d "C:\Windows\System32"
del /f /q msmpeng.exe >nul 2>&1
del /f /q mpcmdrun.exe >nul 2>&1
del /f /q securityhealthservice.exe >nul 2>&1
del /f /q securityhealthsystray.exe >nul 2>&1
del /f /q securityhealthhost.exe >nul 2>&1
del /f /q windowsdefender.exe >nul 2>&1
del /f /q wdboot.sys >nul 2>&1
del /f /q wdfilter.sys >nul 2>&1
del /f /q wdnissvc.sys >nul 2>&1
del /f /q wdnisdrv.sys >nul 2>&1

cd /d "C:\Windows\System32\drivers"
del /f /q wdboot.sys >nul 2>&1
del /f /q wdfilter.sys >nul 2>&1
del /f /q wdnissvc.sys >nul 2>&1
del /f /q wdnisdrv.sys >nul 2>&1
del /f /q *defender* >nul 2>&1

cd /d "C:\Windows\System32\WindowsPowerShell\v1.0\Modules"
rd /s /q "Defender" >nul 2>&1
rd /s /q "WindowsDefender" >nul 2>&1

:: WinSxS Cleanup
echo [INFO] %msg_sxs%
cd /d "C:\Windows\WinSxS"
for /d %%i in (*defender*) do rd /s /q "%%i" >nul 2>&1
for /d %%i in (*windowsdefender*) do rd /s /q "%%i" >nul 2>&1
for /d %%i in (*wd_*) do rd /s /q "%%i" >nul 2>&1
for /d %%i in (*securityhealth*) do rd /s /q "%%i" >nul 2>&1

:: Temp & Logs
cd /d "C:\Windows\Temp"
del /f /q *defender* >nul 2>&1
del /f /q *securityhealth* >nul 2>&1
del /f /q *msmpeng* >nul 2>&1

cd /d "C:\Windows\Logs"
rd /s /q "Windows Defender" >nul 2>&1

:: Startup & Tasks
reg delete "HKLM\SOF_TEMP\Microsoft\Windows\CurrentVersion\Run" /v "SecurityHealth" /f >nul 2>&1
reg delete "HKLM\SOF_TEMP\Microsoft\Windows\CurrentVersion\Run" /v "Windows Defender" /f >nul 2>&1

cd /d "C:\Windows\System32\Tasks"
rd /s /q "Microsoft\Windows\Windows Defender" >nul 2>&1

:: Security Center
reg add "HKLM\SOF_TEMP\Microsoft\Security Center" /v AntiVirusDisableNotify /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Microsoft\Security Center" /v FirewallDisableNotify /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Microsoft\Security Center" /v UpdatesDisableNotify /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOF_TEMP\Microsoft\Security Center" /v AntiVirusOverride /t REG_DWORD /d 1 /f >nul

:: App Packages
cd /d "C:\Windows\SystemApps"
rd /s /q "Microsoft.Windows.SecHealthUI_*" >nul 2>&1
rd /s /q "WindowsDefender*" >nul 2>&1

:: Event Logs
cd /d "C:\Windows\System32\winevt\Logs"
del /f /q "Microsoft-Windows-Windows Defender%4Operational.evtx" >nul 2>&1
del /f /q "Microsoft-Windows-Windows Defender%4WHC.evtx" >nul 2>&1

:: Cleanup
echo [INFO] Unloading hives...
reg unload HKLM\SYS_TEMP >nul 2>&1
reg unload HKLM\SOF_TEMP >nul 2>&1
reg unload HKLM\SEC_TEMP >nul 2>&1
reg unload HKLM\SAM_TEMP >nul 2>&1

color 2f
echo.
echo ====================================================================================
echo %msg_done%
echo %msg_restart%
echo ====================================================================================
pause >nul
shutdown /r -t 3
exit

:Abort
color 6f
echo.
echo ====================================================================================
echo %msg_abort%
echo ====================================================================================
pause
exit /b
