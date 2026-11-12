grammar MiniPython;

// Starting point for the parser
program
    : NEWLINE* (statement NEWLINE+)* statement? NEWLINE* EOF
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

// Allowed values
expression
    : '-' expression
    | expression ('*' | '/' | '%') expression
    | expression ('+' | '-') expression
    | NUMBER
    | STRING
    | ID
    | list
    | BOOLEAN
    | '(' expression ')'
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
    : '\r'? '\n'
    ;

WS
    : [ \t]+ -> skip
    ;