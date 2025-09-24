%{
    #include "stage_2.tab.h"
%}

LETTER [a-zA-Z]
DIGIT [0-9]
ID {LETTER}({LETTER}|{DIGIT})*
NUM {DIGIT}+
RELOP ("<"|">"|"<="|">="|"=="|"!=")
BCSMAIN "BcsMain"
IF "if"
ELSE "else"
WHILE "while"
INT "int"
BOOL "bool"

%%

{IF} {return IF;}
{ELSE} {return ELSE;}
{WHILE} {return WHILE;}
{INT} {return INT;}
{BOOL} {return BOOL;}
{BCSMAIN} {return BCSMAIN;}
[{}();=+*] {return *yytext;}

{ID} {return ID;}
{NUM} {return NUM;}
{RELOP} {return RELOP;}
[ \t\n]+ {}
%%

int yywrap() {
    return 1;
}
