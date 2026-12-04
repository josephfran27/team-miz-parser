grammar MiniPython;
tokens {INDENT , DEDENT}

// Starting point for the parser
program
    : (NEWLINE | line)* EOF
    ;

// A plain statement, or a compound (block) statement
line
    : statement NEWLINE
    | compoundStatement
    ;

// Statements that fit on one line
statement
    : ID assignmentOperator expression
    | 'pass'
    | 'break'
    | 'continue'
    ;

assignmentOperator
    : '='
    | '+='
    | '-='
    | '*='
    | '/='
    ;

// Statements that own a block (these can be nested inside each other)
compoundStatement
    : ifStatement
    | whileStatement
    | forStatement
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

// while loop, e.g.  while x > 0:
whileStatement
    : 'while' expression ':' block
    ;

// for loop, e.g.  for i in range(0, 5):   or   for x in my_list:
forStatement
    : 'for' ID 'in' expression ':' block
    ;

// An indented block, or a single statement on the same line block
block
    : NEWLINE INDENT line+ DEDENT
    | statement NEWLINE
    ;

// Allowed values
expression
    : ID '(' arguments? ')'
    | '-' expression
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

// Arguments to a function call such as range(0, 5)
arguments
    : expression (',' expression)*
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

// Triple-quoted blocks ''' ... ''' or """ ... """ are treated as comments.
// These must come before STRING; the lexer picks the longest match anyway.
BLOCK_COMMENT
    : ( '\'\'\'' .*? '\'\'\''
      | '"""' .*? '"""'
      ) -> skip
    ;

// Strings
STRING
    : '"' (~["\r\n])* '"'
    | '\'' (~['\r\n])* '\''
    ;

// Single-line comments: everything from # to the end of the line
LINE_COMMENT
    : '#' ~[\r\n]* -> skip
    ;

NEWLINE
    : '\r'? '\n' [ \t]*
    ;

WS
    : [ \t]+ -> skip
    ;
