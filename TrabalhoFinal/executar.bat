@echo off
cd /d "%~dp0"
echo Compilando e iniciando Bilheteria Digital...

if not exist bin mkdir bin
dir /s /b src\*.java > sources.txt
javac -encoding UTF-8 -d bin -sourcepath src @sources.txt

if %errorlevel% neq 0 (
    del sources.txt
    echo [ERRO] Falha na compilacao.
    pause
    exit /b %errorlevel%
)

del sources.txt
start javaw -Dfile.encoding=UTF-8 -cp bin com.bilheteria.Main
exit