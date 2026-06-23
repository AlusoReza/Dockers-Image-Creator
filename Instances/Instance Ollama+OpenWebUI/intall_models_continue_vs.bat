@echo off
cd /d "%~dp0"

echo ==================================================
echo    DESCARGA DE MODELOS PARA VISUAL STUDIO CODE
echo ==================================================
echo [!] IMPORTANTE: Asegurate de haber ejecutado primero 
echo     'launch_localAI.bat' y que el contenedor este corriendo.
echo ==================================================
echo.
pause

echo.
echo [+] Paso 1 de 3: Descargando Qwen 2.5 Coder (7B) para el Chat...
echo [!] Esto puede tardar unos minutos dependiendo de tu conexion (4.7 GB).
echo [!] Cuando termine de descargarse y veas el prompt ">>> send a message", 
echo     escribe /exit y pulsa Intro para continuar.
echo.
docker exec -it ollama_local ollama run qwen2.5-coder:7b

echo.
echo --------------------------------------------------
echo [+] Paso 2 de 3: Descargando Qwen 2.5 Coder (1.5B) para Autocompletado...
echo [!] Este es mas ligero y se descargara rapido (~1 GB).
echo [!] Al igual que antes, cuando veas ">>> send a message",
echo     escribe /exit y pulsa Intro para continuar.
echo.
docker exec -it ollama_local ollama run qwen2.5-coder:1.5b

echo.
echo --------------------------------------------------
echo [+] Paso 3 de 3: Descargando Nomic Embed para Indexacion de Proyectos...
echo [!] Este modelo es ultraligero y se descargara casi al instante (~280 MB).
echo [!] Al igual que antes, cuando veas ">>> send a message",
echo     escribe /exit y pulsa Intro para finalizar.
echo.
docker exec -it ollama_local ollama run nomic-embed-text:latest

echo.
echo ==================================================
echo   ¡Todo listo! Modelos instalados en la RX 9070 XT.
echo   Ya puedes abrir VS Code y empezar a programar.
echo ==================================================
echo.
pause