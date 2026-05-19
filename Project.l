%{
#include<stdio.h>
%}

DIGIT      [0-9]
LETTER     [A-Za-z]

ID         ({LETTER}|_)(({LETTER}|{DIGIT}|_)*)

FLOAT      {DIGIT}+"."[0-9]{1,6}
DOUBLE     {DIGIT}+"."[0-9]{7,12}
INT        {DIGIT}+

IF          jodi[ \t]*\([^)]*\)[ \t]*\{[^}]*\}

ELSE        nahole[ \t]*\{[^}]*\}

WHILE       jotokkhon[ \t]*\([^)]*\)[ \t]*\{[^}]*\}

LOOP        ghurau[ \t]*\([^)]*\)[ \t]*\{[^}]*\}

PRINT       dekhao[ \t]*\([^)]*\)[ \t]*;

INTEGER     purnoshongkha

FLOATTYPE   doshomik

DOUBLETYPE  boro_doshomik

%%

{IF}         { printf("IF Condition Found\n"); }

{ELSE}       { printf("ELSE Condition Found\n"); }

{WHILE}      { printf("While Loop Found\n"); }

{LOOP}       { printf("For Loop Found\n"); }

{PRINT}      { printf("Print Statement Found\n"); }

{INTEGER}    { printf("Integer Data Type Found\n"); }

{FLOATTYPE}  { printf("Float Data Type Found\n"); }

{DOUBLETYPE} { printf("Double Data Type Found\n"); }

{DOUBLE}     { printf("Double Number Found\n"); }

{FLOAT}      { printf("Float Number Found\n"); }

{INT}        { printf("Integer Number Found\n"); }

{ID}         { printf("Identifier Found\n"); }

[ \t\n]+     ;

.            { printf("Unknown Token\n"); }

%%

int main()
{
    printf("Enter the input:\n");

    yylex();

    return 0;
}

int yywrap()
{
    return 1;
}