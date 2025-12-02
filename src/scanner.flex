/* scanner.flex - analisador léxico */

import java_cup.runtime.Symbol;

%%

%class Scanner
%unicode
%cup
%line
%column

%{

/* símbolos auxiliares */
private Symbol symbol(int type) {
    return new Symbol(type, yyline + 1, yycolumn + 1);
}

private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline + 1, yycolumn + 1, value);
}

%}

/* --------- MACROS --------- */

DIGIT       = [0-9]
LETTER      = [a-zA-Z_]
ID          = {LETTER}({LETTER}|{DIGIT})*
INT_CONST   = {DIGIT}+
FLOAT_CONST = {DIGIT}+"."{DIGIT}+

WS          = [ \t\r\n\f]+
COMMENT_SL  = "//".*        /* comentário de uma linha */
COMMENT_ML  = "/*"([^*]|\*+[^*/])*\*+"/"   /* multi-linha simples */

%%

/* --------- ESPAÇOS E COMENTÁRIOS --------- */

{WS}            { /* ignora espaço em branco */ }

{COMMENT_SL}    { /* ignora comentário de linha */ }

{COMMENT_ML}    { /* ignora comentário de bloco */ }

/* --------- PALAVRAS-CHAVE --------- */

"if"            { return symbol(sym.IF); }
"else"          { return symbol(sym.ELSE); }
"while"         { return symbol(sym.WHILE); }
"return"        { return symbol(sym.RETURN); }
"int"           { return symbol(sym.INT); }
"float"         { return symbol(sym.FLOAT); }

/* --------- OPERADORES RELACIONAIS --------- */

"=="            { return symbol(sym.EQ); }
"!="            { return symbol(sym.NE); }
"<="            { return symbol(sym.LE); }
">="            { return symbol(sym.GE); }
"<"             { return symbol(sym.LT); }
">"             { return symbol(sym.GT); }

/* --------- OPERADORES ARITMÉTICOS E ATRIBUIÇÃO --------- */

"+"             { return symbol(sym.PLUS); }
"-"             { return symbol(sym.MINUS); }
"*"             { return symbol(sym.TIMES); }
"/"             { return symbol(sym.DIV); }
"="             { return symbol(sym.ASSIGN); }

/* --------- DELIMITADORES --------- */

";"             { return symbol(sym.SEMI); }
","             { return symbol(sym.COMMA); }
"("             { return symbol(sym.LPAREN); }
")"             { return symbol(sym.RPAREN); }
"{"             { return symbol(sym.LBRACE); }
"}"             { return symbol(sym.RBRACE); }

/* --------- CONSTANTES NUMÉRICAS --------- */

{FLOAT_CONST}   { return symbol(sym.FLOAT_CONST, yytext()); }
{INT_CONST}     { return symbol(sym.INT_CONST, yytext()); }

/* --------- IDENTIFICADORES --------- */

{ID}            { return symbol(sym.ID, yytext()); }

/* --------- QUALQUER OUTRO CARACTERE = ERRO LÉXICO --------- */

. {
    System.err.println(
        "Erro léxico: caractere inválido '" + yytext() +
        "' na linha " + (yyline + 1) + ", coluna " + (yycolumn + 1)
    );
    /* não retorna token, só avisa e continua */
}
