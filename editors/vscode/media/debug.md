## Before you start

Debugging needs two more things:

- **clang**, because only its builds say which line a program is at
- a debugger extension: **CodeLLDB**, or Microsoft's **C/C++** (which is the one to use on Windows)

Breakpoints, stepping, the call stack, and variables that hold numbers and `bool` work. Text, lists and structs are shown as the addresses or handles they are.

To pass arguments to your program, run **Train: Create Launch Configuration** and fill in `args`.
