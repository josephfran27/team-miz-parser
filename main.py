import sys
from antlr4 import FileStream, CommonTokenStream
from antlr4.Token import CommonToken
from antlr4.ListTokenSource import ListTokenSource
from antlr4.tree.Trees import Trees

# Lexer and parser that ANTLR generates 
from MiniPythonLexer import MiniPythonLexer
from MiniPythonParser import MiniPythonParser

# Number of spaces a tab counts as for indentation
TAB_WIDTH = 4

# Create a new token, copying its line/column information from another token
def make_token(token_type, text, ref):
    token = CommonToken(type=token_type)
    token.text = text
    token.line = ref.line
    token.column = ref.column
    return token

# Count the spaces after the line break, taking tabs into account
def indent_width(newline_text):
    trailing = newline_text.split('\n')[-1]
    return len(trailing.replace('\t', ' ' * TAB_WIDTH))

def indent_tokens(lexer):
    NEWLINE = MiniPythonParser.NEWLINE
    INDENT = MiniPythonParser.INDENT
    DEDENT = MiniPythonParser.DEDENT

    raw = lexer.getAllTokens()      # Get all tokens from the lexer
    out = []                        # Final list of tokens to return
    indent_stack = [0]              # Stack of indentation levels
    bracket_depth = 0               # Number of ( or [ currently open

    for i, token in enumerate(raw):
        # Track brackets
        if token.text in ('(', '['):
            bracket_depth += 1
        elif token.text in (')', ']'):
            bracket_depth = max(0, bracket_depth - 1)
        
        # Non-newline tokens pass through unchanged
        if token.type != NEWLINE:
            out.append(token)
            continue

        # Ignore newlines inside brackets
        if bracket_depth > 0:
            continue

        nxt = raw[i + 1] if i + 1 < len(raw) else None

        # Skip blank lines, but keep the last newline before a dedent
        if nxt is not None and nxt.type == NEWLINE:
            continue

        # Add a NEWLINE to mark end of statement
        if out and out[-1].type not in (NEWLINE, INDENT, DEDENT):
            out.append(make_token(NEWLINE, '\n', token))

        # End of file is handled after the loop
        if nxt is None:
            continue

        width = indent_width(token.text)

        if width > indent_stack[-1]:
            # Indent further so new block starts
            indent_stack.append(width)
            out.append(make_token(INDENT, '<INDENT>', nxt))
        else:
            # Indented less, so close blocks until we match the new level
            while width < indent_stack[-1]:
                indent_stack.pop()
                out.append(make_token(DEDENT, '<DEDENT>', nxt))
            # The new indent must match an existing level
            if width != indent_stack[-1]:
                raise SyntaxError(f"Indentation error at line {nxt.line}")
    
    # Close the last statement if the file doesn't end in a newline
    if out and out[-1].type not in (NEWLINE, INDENT, DEDENT):
        out.append(make_token(NEWLINE, '\\n', out[-1]))

    # Close any remaining open blocks
    while len(indent_stack) > 1:
        indent_stack.pop()
        out.append(make_token(DEDENT, '<DEDENT>', out[-1]))
    
    return out

def main(path):
    # Read the input file and split it into tokens
    lexer = MiniPythonLexer(FileStream(path, encoding='utf-8'))

    # Add the indentation tokens then hand the result to parser
    tokens = CommonTokenStream(ListTokenSource(indent_tokens(lexer)))
    parser = MiniPythonParser(tokens)

    # Parse starting from the 'program' rule in the grammar
    tree = parser.program()

    # Stop if there were any syntax errors
    errors = parser.getNumberOfSyntaxErrors()
    if errors > 0:
        print(f"{errors} syntax errors found, aborting parse")
        sys.exit(1)

    # Print the parse tree 
    print(Trees.toStringTree(tree, None, parser))
    print("Parse completed successfully")

# Run from the command line
if __name__ == '__main__':
    if len(sys.argv) != 2:
        print("Usage: python main.py <input_file>")
        sys.exit(1)
    main(sys.argv[1])