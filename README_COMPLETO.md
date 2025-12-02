# Compilador Básico Front-end

Trabalho de Aspectos Teóricos da Computação - AV3  
Professor: Ronaldo Gonçalves Junior  
Fundação Edson Queiroz - Universidade de Fortaleza

## 📖 Descrição

Este projeto implementa um compilador básico front-end composto por:
- **Analisador Léxico** (Scanner) usando JFlex
- **Analisador Sintático** (Parser) usando Java CUP

O compilador processa código-fonte em uma linguagem de programação simples e gera uma árvore sintática abstrata (AST) representada como string.

## 🏗️ Estrutura do Projeto

```
trabalhoCompilador/
├── lib/
│   ├── java-cup-11b.jar          # Biblioteca Java CUP
│   ├── java-cup-runtime-11b.jar  # Runtime do Java CUP
│   └── jflex-1.8.2.jar           # Biblioteca JFlex
├── src/
│   ├── scanner.flex              # Especificação léxica (JFlex)
│   ├── parser.cup                # Especificação sintática (CUP)
│   ├── Main.java                 # Programa principal
│   ├── MainScanner.java          # Teste do scanner
│   └── [arquivos gerados]        # Scanner.java, Parser.java, sym.java
├── input.txt                     # Arquivo de entrada de teste
├── compilar.bat                  # Script de compilação (Windows)
├── compilar.sh                   # Script de compilação (Linux/Mac)
├── SOLUCAO_DO_ERRO.md           # Documentação da correção aplicada
└── README.md                     # Este arquivo
```

## 🚀 Como Compilar

### Opção 1: Usando Scripts Automáticos

#### Windows:
```batch
compilar.bat
```

#### Linux/Mac:
```bash
chmod +x compilar.sh
./compilar.sh
```

### Opção 2: Compilação Manual

#### Passo 1: Gerar o Scanner
```bash
# Windows
java -cp "lib\jflex-1.8.2.jar;lib\java-cup-runtime-11b.jar" jflex.Main src\scanner.flex

# Linux/Mac
java -cp "lib/jflex-1.8.2.jar:lib/java-cup-runtime-11b.jar" jflex.Main src/scanner.flex
```

#### Passo 2: Gerar o Parser
```bash
# Windows
java -cp "lib\java-cup-11b.jar;lib\java-cup-runtime-11b.jar" java_cup.Main -parser Parser src\parser.cup
move Parser.java src\
move sym.java src\

# Linux/Mac
java -cp "lib/java-cup-11b.jar:lib/java-cup-runtime-11b.jar" java_cup.Main -parser Parser src/parser.cup
mv Parser.java src/
mv sym.java src/
```

#### Passo 3: Compilar os Arquivos Java
```bash
# Windows
javac -cp "lib\java-cup-runtime-11b.jar;src" src\*.java

# Linux/Mac
javac -cp "lib/java-cup-runtime-11b.jar:src" src/*.java
```

## ▶️ Como Executar

### Executar o Compilador Completo
```bash
# Windows
java -cp "lib\java-cup-runtime-11b.jar;src" Main input.txt

# Linux/Mac
java -cp "lib/java-cup-runtime-11b.jar:src" Main input.txt
```

### Testar Apenas o Scanner (Análise Léxica)
```bash
# Windows
java -cp "lib\java-cup-runtime-11b.jar;src" MainScanner input.txt

# Linux/Mac
java -cp "lib/java-cup-runtime-11b.jar:src" MainScanner input.txt
```

## 📝 Linguagem Suportada

A linguagem implementada suporta:

### Tipos de Dados
- `int` - Números inteiros
- `float` - Números de ponto flutuante

### Declarações de Variáveis
```c
int x;
float y;
int z = 10;
float w = 3.14;
```

### Expressões e Operadores
- **Aritméticos**: `+`, `-`, `*`, `/`
- **Relacionais**: `==`, `!=`, `<`, `<=`, `>`, `>=`
- **Atribuição**: `=`

### Estruturas de Controle
```c
if (x > 5) {
    y = y + 1;
} else {
    y = y - 1;
}

while (x < 10) {
    x = x + 1;
}
```

### Funções
```c
int soma(int a, int b) {
    return a + b;
}

float media(float x, float y) {
    return (x + y) / 2.0;
}
```

### Chamadas de Função
```c
x = soma(2, 3);
y = media(10.0, 20.0);
```

### Comentários
```c
// Comentário de linha única

/* Comentário
   de múltiplas
   linhas */
```

## 📄 Exemplo de Código (input.txt)

```c
int x;
float y;
x = 10;
y = 3.5;
if (x > 5) {
    y = y + x;
} else {
    y = y - 1;
}
int soma(int a, int b) {
    return a + b;
}
x = soma(2, 3);
```

## 🔧 Saída Esperada

```
Iniciando análise sintática...
Arvore sintática gerada:
decl(int x)
decl(float y)
x = 10
y = 3.5
if (x > 5) {
y = y + x
} else {
y = y - 1
}
func int soma(int a, int b) {
return a + b
}
x = soma(2, 3)
```

## ⚙️ Requisitos

- **Java JDK 11** ou superior
- **JFlex 1.8.2** (incluído em `lib/`)
- **Java CUP 11b** (incluído em `lib/`)

### Verificar Instalação do Java
```bash
java -version
javac -version
```

## 🐛 Solução de Problemas

### Erro: "UnsupportedClassVersionError"
**Causa**: Arquivos `.class` foram compilados com uma versão mais recente do Java.  
**Solução**: Delete todos os arquivos `.class` e recompile:
```bash
rm -f src/*.class  # Linux/Mac
del /Q src\*.class  # Windows
```
Em seguida, execute o script de compilação novamente.

### Erro: "Syntax error instead expected token classes are [EOF, FLOAT, LBRACE]"
**Causa**: Este erro foi corrigido na versão atual. Se ainda ocorrer, consulte `SOLUCAO_DO_ERRO.md`.  
**Solução**: Certifique-se de que a linha 57 de `src/parser.cup` contém:
```cup
| stmt:s {: RESULT = s; :}
```

### Erro: "NoClassDefFoundError: java_cup/runtime/Symbol"
**Causa**: O classpath não está configurado corretamente.  
**Solução**: Sempre inclua `lib/java-cup-runtime-11b.jar` no classpath ao executar.

## 📚 Documentação Adicional

- **SOLUCAO_DO_ERRO.md** - Explicação detalhada do erro sintático e como foi corrigido
- **T291-TrabalhoAV3.pdf** - Especificação original do trabalho

## 👥 Etapas do Trabalho

### ✅ Etapa 1: Analisador Léxico com JFlex
- [x] Especificação léxica (`scanner.flex`)
- [x] Classe Scanner Java gerada automaticamente
- [x] Script de teste (`MainScanner.java`)

### ✅ Etapa 2: Analisador Sintático com JCup
- [x] Especificação gramatical (`parser.cup`)
- [x] Classes Parser e sym geradas automaticamente
- [x] Construção da árvore sintática

### ✅ Etapa 3: Integração
- [x] Integração Scanner + Parser
- [x] Código-fonte de entrada (`input.txt`)
- [x] Demonstração da solução integrada
- [x] Scripts de compilação automatizados

## 📦 Entregáveis

1. ✅ Arquivo de especificação JFlex (`.flex`) e classe Scanner Java gerada
2. ✅ Arquivo de especificação JCup (`.cup`) e classes Parser Java geradas
3. ✅ Scripts de teste e demonstração de integração
4. ✅ Código-fonte de entrada (`input.txt`)
5. ✅ Arquivo README explicando como compilar e executar

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais como parte do curso de Aspectos Teóricos da Computação.

---

**Desenvolvido com ☕ e Java**
