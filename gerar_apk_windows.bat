@echo off
chcp 65001 >nul
echo ============================================================
echo   SG2S - GERADOR AUTOMATICO DE APK (AET NR-17 / NR-1)
echo ============================================================
echo.
echo [1/4] Instalando dependencias do Capacitor...
call npm install
if errorlevel 1 goto erro

echo [2/4] Criando e configurando projeto Android...
if not exist android (
  call npx cap add android
)
call node scripts/configure-android.js
call npx cap sync android

echo [3/4] Compilando APK (requer Java 17 e Android SDK instalados)...
cd android
call gradlew.bat assembleDebug
if errorlevel 1 goto erro

echo.
echo [4/4] PRONTO! Seu APK foi gerado em:
echo android\app\build\outputs\apk\debug\app-debug.apk
echo.
pause
exit /b 0

:erro
echo.
echo Ocorreu um erro. Verifique se Node.js 20, Java 17 e Android Studio/SDK estao instalados,
echo ou use a Opcao 1 do README_GERAR_APK.md (compilacao gratuita na nuvem via GitHub Actions).
pause
exit /b 1
