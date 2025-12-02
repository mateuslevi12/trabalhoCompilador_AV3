@echo off
echo ===================================
echo Script de Compilacao do Compilador
echo ===================================
echo.

REM Limpar arquivos antigos
echo [1/4] Limpando arquivos .class antigos...
del /Q src\*.class 2>nul

REM Gerar o Scanner
echo [2/4] Gerando o Scanner a partir do scanner.flex...
java -cp "lib\jflex-1.8.2.jar;lib\java-cup-runtime-11b.jar" jflex.Main src\scanner.flex

REM Gerar o Parser
echo [3/4] Gerando o Parser a partir do parser.cup...
java -cp "lib\java-cup-11b.jar;lib\java-cup-runtime-11b.jar" java_cup.Main -parser Parser src\parser.cup
move /Y Parser.java src\ >nul
move /Y sym.java src\ >nul

REM Compilar todos os arquivos Java
echo [4/4] Compilando os arquivos Java...
javac -cp "lib\java-cup-runtime-11b.jar;src" src\*.java

echo.
echo Compilacao concluida com sucesso!
echo.
echo Para executar o compilador, use:
echo   java -cp "lib\java-cup-runtime-11b.jar;src" Main input.txt
echo.
pause
