%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);

extern int yylineno;
extern char *yytext;
extern FILE *yyin;
%}

%token WAYAL KAAM
%token NUMBER LAFAZ
%token AGAR NAE_TU
%token KRO JAB_TK
%token DIKHAO LIKHWAO
%token WAPIS
%token SACH JHOOT
%token KHATAM

%token ID INT FLOAT STRING
%token ASSIGN
%token PLUS MINUS
%token LPAREN RPAREN LBRACE RBRACE
%token DOLLAR

%start program

%%


program
    : WAYAL KAAM LBRACE stmt_list KHATAM RBRACE
        { printf("Syntax analysis successful\n"); }
    ;

stmt_list
    : stmt_list statement
    | /* empty */
    ;

statement
    : declaration DOLLAR
    | assignment DOLLAR
    | output_stmt DOLLAR
    | input_stmt DOLLAR
    | if_stmt
    | loop_stmt
    | return_stmt DOLLAR
    ;

declaration
    : NUMBER ID ASSIGN expr
    | LAFAZ ID ASSIGN STRING
    ;

assignment
    : ID ASSIGN expr
    ;

output_stmt
    : DIKHAO expr
    | DIKHAO STRING
    ;

input_stmt
    : LIKHWAO ID
    ;

if_stmt
    : AGAR LPAREN condition RPAREN LBRACE stmt_list RBRACE
    | AGAR LPAREN condition RPAREN LBRACE stmt_list RBRACE
      NAE_TU LBRACE stmt_list RBRACE
    ;

loop_stmt
    : JAB_TK LPAREN condition RPAREN
      KRO LBRACE stmt_list RBRACE
    ;

return_stmt
    : WAPIS expr
    ;

condition
    : SACH
    | JHOOT
    | expr
    ;

expr
    : expr PLUS term
    | expr MINUS term
    | term
    ;

term
    : INT
    | FLOAT
    | ID
    | LPAREN expr RPAREN
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax Error at line %d near '%s'\n", yylineno, yytext);
}

int main(int argc, char *argv[])
{
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("File open error");
            return 1;
        }
    }
    yyparse();
    return 0;
}

