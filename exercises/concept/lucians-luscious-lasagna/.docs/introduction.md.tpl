# Introduction

%{concept:basics}

## Arithmetic (`expr`)

Tcl does not evaluate math expressions automatically -- use the `expr` command with braces `{...}` to perform arithmetic.
The usual C-style operators (`+`, `-`, `*`, `/`, etc.) are available, and variables can be used directly as operands inside the expression:

```tcl
set x 2
set sum [expr {$x + 3}]
```

We will learn more about `expr` in later chapters.

