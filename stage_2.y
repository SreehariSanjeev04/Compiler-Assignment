%{
    #include<stdio.h>
    #include<stdlib.h>
%}

%token ID NUM RELOP BCSMAIN IF ELSE WHILE INT BOOL
%left '+'
%left '*'

%%

program: 
    BCSMAIN '{' declist stmtlist '}'
    ;

declist:
    declist decl 
    | decl
    ;

decl:
    type ID';'
    ;

type:
    INT
    | BOOL
    ;

stmtlist:
    stmtlist';' stmt
    | stmt
    ;

stmt:
    ID '=' aexpr
    | IF '(' expr ')' '{' stmtlist '}' ELSE '{' stmtlist '}'
    | WHILE '('  expr ')' '{' stmtlist '}'
    ;

expr:
    aexpr RELOP aexpr
    | aexpr
    ;

aexpr: 
    aexpr '+' aexpr
    | term
    ;

term:
    term '*' factor
    | factor
    ;

factor:
    ID
    | NUM
    ;

%%

void yyerror(char *s){
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    int result = yyparse();
    if(result == 0) {
        printf("Parsing Successful\n");
    } else {
        printf("Syntax Error\n");
    }
}