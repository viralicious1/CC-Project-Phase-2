%{
#include "parser.tab.h"
#include <stdio.h>
extern int yylineno;
%}

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INT         {DIGIT}+
FLOAT       {DIGIT}+(\.{DIGIT}+)
STRING      \"([^\"\\]|\\.)*\"
WHITESPACE  [ \t\r]+

%%

\n              ;   /* yylineno is auto-incremented */

"WAYAL"         { return WAYAL; }
"KAAM"          { return KAAM; }
"NUMBER"        { return NUMBER; }
"LAFAZ"         { return LAFAZ; }
"AGAR"          { return AGAR; }
"NAE_TU"        { return NAE_TU; }
"KRO"           { return KRO; }
"JAB_TK"        { return JAB_TK; }
"DIKHAO"        { return DIKHAO; }
"LIKHWAO"       { return LIKHWAO; }
"WAPIS"         { return WAPIS; }
"SACH"          { return SACH; }
"JHOOT"         { return JHOOT; }
"KHATAM"        { return KHATAM; }

{FLOAT}         { return FLOAT; }
{INT}           { return INT; }
{STRING}        { return STRING; }
{ID}            { return ID; }

"<-"            { return ASSIGN; }
"+"             { return PLUS; }
"-"             { return MINUS; }

"{"             { return LBRACE; }
"}"             { return RBRACE; }
"("             { return LPAREN; }
")"             { return RPAREN; }
"$"             { return DOLLAR; }

{WHITESPACE}    ;   /* skip spaces */

.               { return yytext[0]; }

%%

