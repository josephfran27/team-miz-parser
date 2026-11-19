grammar MiniPython;
tokens {INDENT , DEDENT}

// Starting point for the parser
program
    : (NEWLINE | line)* EOF
    ;

// A plain statement, or an if block
line
    : statement NEWLINE
    | ifStatement
    ;

// A basic assignment
statement
    : ID assignmentOperator expression
    ;

assignmentOperator
    : '='
    | '+='
    | '-='
    | '*='
    | '/='
    ;

// if, elif, and else statments
ifStatement
    : 'if' expression ':' block elifClause * elseClause?
    ;

elifClause
    : 'elif' expression ':' block
    ;

elseClause
    : 'else' ':' block
    ;

// An indented block, or a single statement on the same line block
block
    : NEWLINE INDENT line+ DEDENT
    | statement NEWLINE
    ;

// Allowed values
expression
    : '-' expression
    | expression ('*' | '/' | '%') expression
    | expression ('+' | '-') expression
    | expression comparisonOperator expression
    | 'not' expression
    | expression 'and' expression
    | expression 'or' expression
    | NUMBER
    | STRING
    | ID
    | list
    | BOOLEAN
    | '(' expression ')'
    ;

comparisonOperator
    : '<'
    | '<='
    | '>'
    | '>='
    | '=='
    | '!='
    ;

list
    : '[' (expression (',' expression)*)? ']'
    ;

BOOLEAN
    : 'True'
    | 'False'
    ;

// Variable names
ID
    : [a-zA-Z_][a-zA-Z_0-9]*
    ;

// Integers and decimals
NUMBER
    : [0-9]+ ('.' [0-9]+)?
    ;

// Strings
STRING
    : '"' (~["\r\n])* '"'
    | '\'' (~['\r\n])* '\''
    ;

NEWLINE
    : '\r'? '\n' [ \t]*
    ;

WS
    : [ \t]+ -> skip
    ;