%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"

void yyerror(const char* msg);
%}

%option noyywrap

%%

[ \t\n]+                 { /* ignore whitespace */ }
"//".*                   { /* ignore comments */ }

"if"                     { return IF; }
"else"                   { return ELSE; }
"for"                    { return FOR; }
"print"                  { return PRINT; }

"=="                     { return EQ; }
"!="                     { return NEQ; }
"<="                     { return LE; }
">="                     { return GE; }
"<"                      { return LT; }
">"                      { return GT; }

"+"                      { return PLUS; }
"-"                      { return MINUS; }
"*"                      { return TIMES; }
"/"                      { return DIVIDE; }
"="                      { return ASSIGN; }

"("                      { return LPAREN; }
")"                      { return RPAREN; }
"{"                      { return LBRACE; }
"}"                      { return RBRACE; }
";"                      { return SEMICOLON; }

[0-9]+(\.[0-9]+)?        { yylval.num = atof(yytext); return NUMBER; }
[a-zA-Z][a-zA-Z0-9_]*    { yylval.id = strdup(yytext); return IDENTIFIER; }
\"[^\"]*\"               { 
                           yytext[strlen(yytext)-1] = '\0'; /* remove trailing quote */
                           yylval.str = strdup(yytext+1);   /* skip first quote */
                           return STRING; 
                         }

.                        { yyerror("Invalid character"); }

%% 