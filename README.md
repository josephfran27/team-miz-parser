# team-miz-parser

A parser for a subset of Python 3, built with **ANTLR 4** and a Python driver. It reads a Python source file and prints its **parse tree**, or reports syntax errors if the code doesn't match the grammar.

## Team Members

| Name | GitHub |
|------|--------|
| Joseph France | @josephfran27 |
| Jake Alderman | @jake-alderman |
| Tony Janiak | @tjaniak05 |

## Project Overview

The parser was built in three deliverables:

| Deliverable | Features | Test file |
|---|---|---|
| **#1** | Arithmetic operators (`+ - * / %`) and assignment operators (`= += -= *= /=`) | `project_deliverable_1.py` |
| **#2** | `if` / `elif` / `else` blocks and conditionals (`< <= > >= == != and or not`) | `project_deliverable_2.py` |
| **#3** | `while` and `for` loops, nested structures, and comments (`#`, `'''`, `"""`) | `project_deliverable_3.py` |

**Files:**
- `MiniPython.g4`: the ANTLR grammar
- `main.py`: the driver. It runs the lexer, adds `INDENT`/`DEDENT` tokens to handle Python's indentation, runs the parser, and prints the parse tree
- `project_deliverable_*.py`: sample input programs
- `parse_tree_deliverable_*.txt`: saved parser output for the samples

## Requirements

- Python 3.8+
- Java 11+ (needed only to generate the parser from the grammar)
- ANTLR 4.13.2 and `antlr4-python3-runtime` 4.13.2 (the two versions must match)

## Setup

```bash
git clone https://github.com/<your-org>/team-miz-parser.git
cd team-miz-parser
pip install antlr4-tools antlr4-python3-runtime==4.13.2
antlr4 -v 4.13.2 -Dlanguage=Python3 MiniPython.g4
```

The last command generates `MiniPythonLexer.py` and `MiniPythonParser.py` from the grammar. Run it again whenever you change `MiniPython.g4`.

## How to Use / Run

```bash
python main.py <input_file>
```

For example:

```bash
python main.py project_deliverable_3.py
```

When the input is valid, the parser prints the parse tree followed by `Parse completed successfully`. When it isn't, the parser prints the syntax errors it found and exits.