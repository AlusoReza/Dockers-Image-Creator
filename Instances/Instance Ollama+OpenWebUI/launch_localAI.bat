@echo off
:: Forzar a que el script se ejecute en la carpeta donde está guardado
cd /d "%~dp0"

:MENU
cls
echo ==================================================
echo     ENTORNO DE IA LOCAL - GPU AMD (ROCm)          
echo ==================================================
echo 1. Arrancar contenedor IA (Segundo plano)
echo 2. Detener contenedor IA
echo 3. Ver Logs en tiempo real (Monitoreo/Pruebas)
echo 4. Ejecutar prueba rapida (Qwen2.5-Coder)
echo 5. Salir
echo ==================================================
echo.

:: El comando CHOICE bloquea el teclado y solo acepta los números del 1 al 5
choice /c 12345 /n /m "Selecciona una opcion [1-5]: "

:: En Batch, las comprobaciones de ERRORLEVEL se hacen de mayor a menor
if errorlevel 5 goto OP_SALIR
if errorlevel 4 goto OP_PRUEBA
if errorlevel 3 goto OP_LOGS
if errorlevel 2 goto OP_DETENER
if errorlevel 1 goto OP_ARRANCAR

:OP_ARRANCAR
echo.
echo [+] Levantando contenedores con Docker Compose...
docker-compose up -d
echo [!] Servidor Ollama: http://localhost:11434
echo [!] Interfaz WebUI:  http://localhost:3000
echo.
pause
goto MENU

:OP_DETENER
echo.
echo [-] Deteniendo y limpiando contenedores...
docker-compose down
echo.
pause
goto MENU

:OP_LOGS
echo.
echo [+] Mostrando logs (Presiona Ctrl+C para salir)...
docker-compose logs -f
echo.
pause
goto MENU

:OP_PRUEBA
echo.
echo [+] Conectando con el contenedor...
echo [!] Si el modelo no existe, comenzara la descarga automatica.
docker exec -it ollama_local ollama run qwen2.5-coder:7b
echo.
pause
goto MENU

:OP_SALIR
echo.
echo [!] Cerrando el entorno de IA. ¡Hasta la proxima!
timeout /t 2 >nul
exit