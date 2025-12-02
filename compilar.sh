#!/bin/bash

echo "==================================="
echo "Script de Compilação do Compilador"
echo "==================================="
echo ""

# Limpar arquivos antigos
echo "[1/4] Limpando arquivos .class antigos..."
rm -f src/*.class

# Gerar o Scanner
echo "[2/4] Gerando o Scanner a partir do scanner.flex..."
java -cp "lib/jflex-1.8.2.jar:lib/java-cup-runtime-11b.jar" jflex.Main src/scanner.flex

# Gerar o Parser
echo "[3/4] Gerando o Parser a partir do parser.cup..."
java -cp "lib/java-cup-11b.jar:lib/java-cup-runtime-11b.jar" java_cup.Main -parser Parser src/parser.cup
mv Parser.java src/
mv sym.java src/

# Compilar todos os arquivos Java
echo "[4/4] Compilando os arquivos Java..."
javac -cp "lib/java-cup-runtime-11b.jar:src" src/*.java

echo ""
echo "✓ Compilação concluída com sucesso!"
echo ""
echo "Para executar o compilador, use:"
echo "  java -cp \"lib/java-cup-runtime-11b.jar:src\" Main input.txt"
echo ""
