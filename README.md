# Trabalho AV3 – Compilador Básico Front-End

## Etapas implementadas
- Scanner com JFlex (`scanner.flex`)
- Parser com JCup (`parser.cup`)
- Integração e execução via `Main.java`
- Script de teste do scanner (`MainScanner.java`)
- Arquivo de entrada (`input.txt`)

## Como compilar e rodar (Windows)
1. Gerar o scanner:
   ```bash
   java -cp "lib\jflex-1.8.2.jar;lib\java-cup-runtime-11b.jar" jflex.Main src\scanner.flex

2. Gerar Parser.java e sym.java (JavaCUP)
   ```bash
   java -cp "lib\jflex-1.8.2.jar;lib\java-cup-runtime-11b.jar" jflex.Main src\scanner.flex

3. Compilar todos os .java
   ```bash
   javac -cp "lib\java-cup-11b.jar;lib\java-cup-runtime-11b.jar;src" src\*.java

4. Rodar o scanner (listar tokens do input.txt)
   ```bash
   java -cp "lib\java-cup-11b.jar;lib\java-cup-runtime-11b.jar;src" MainScanner input.txt

5. Rodar o parser integrado (árvore sintática)
   ```bash
   java -cp "lib\java-cup-11b.jar;lib\java-cup-runtime-11b.jar;src" Main input.txt
