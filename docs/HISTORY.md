# History of Tcl and "Everything Is a String"

Tcl has an unusual design philosophy -- one that makes much more sense once you see the problem it was invented to solve.

## Origins: An Embeddable Tool Command Language (1987--1988)

In the 1980s, John Ousterhout and his students at UC Berkeley built several integrated circuit (IC) design tools, such as *Magic* and *Crystal*.
Each tool needed an interactive command language, and each ended up with its own small, ad-hoc parser that lacked proper variables, procedures, or control flow.

While on sabbatical at DEC's Western Research Laboratory in the fall of 1987, Ousterhout conceived of a reusable C library package that any application could embed: **Tcl** (Tool Command Language).
He implemented the first version upon returning to Berkeley in early 1988, and by the summer of 1988 it was powering internal tools such as the *mx* text editor and *tx* terminal emulator.

Because Tcl was designed to glue C application commands together without forcing every C extension to register complex type descriptors, it adopted a single, uniform interface: **every command receives strings and returns a string**.
That design decision became known as **Everything Is a String** (**EIAS**).

## Evolution: Tk, Sun, Scriptics, and Tcl 9

Tcl quickly grew beyond small CAD utilities:

- **Berkeley and Tk (1988--1994)**: Ousterhout created the Tk GUI toolkit on top of Tcl, giving Unix applications a remarkably fast way to build graphical interfaces.
- **Sun Microsystems and SunScript (1994--1998)**: Ousterhout joined Sun Microsystems Laboratories in 1994 to lead a team advancing Tcl and Tk (later spun into the *SunScript* unit in 1997). During this era, Tcl 8.0 introduced a bytecode compiler, namespaces, and **dual-ported values** so scripts stayed fast without giving up string semantics.
- **Scriptics and the Tcl Core Team (1998--present)**: In 1998 Ousterhout founded Scriptics to commercialize Tcl tooling, and stewardship of the core language later transitioned to the open-source **Tcl Core Team**.
- **Modern Tcl (Tcl 9.x)**: Tcl 9 builds on decades of stability with full 64-bit capacities, UTF-8 defaults, `const` read-only bindings, `lseq`, `dict getwithdefault`, `tcl::process`, and modern `TclOO` refinements.

For Ousterhout's own detailed account of these early years, see the [History of Tcl][history] on the official Tcl website.
Around the same time in 1994, Richard Stallman's *"Why you should not use Tcl"* post sparked a famous month-long Usenet debate -- archived as [The Tcl War][tcl-war] -- over string-based scripting vs. Lisp-like extension languages, which helped motivate the GNU Project's Scheme-based Guile.

## "Everything Is a String" in Practice

At the script level, every Tcl value -- whether it represents text, an integer, a floating-point number, a boolean, a list, a dictionary, or a block of code -- has a canonical string representation.

### Values Keep Their Formatting

Because operations do not mutate a value's underlying string form, using a value in an arithmetic or list command never strips formatting such as leading zeros or whitespace:

```tcl
set port "08080"
puts "Text length: [string length $port]"
# => Text length: 5
puts "Next port: [expr {$port + 1}]"
# => Next port: 8081
puts "Original value: $port"
# => Original value: 08080
```

Values do not carry a rigid type tag at the language level; instead, **commands** decide how to interpret the string you pass them:

- `string length $x` treats `$x` as a sequence of characters.
- `expr {$x + 1}` treats `$x` as a number.
- `llength $x` treats `$x` as a Tcl list.

### Internal Representations and Shimmering

Early Tcl (1.x--7.x) literally stored and re-parsed strings everywhere.
Starting in Tcl 8.0, the interpreter stores each value internally as a dual-ported structure (`Tcl_Obj`) that can hold:

1. A **string representation** (the canonical text).
2. A cached **internal representation** (such as a native integer, double, list, dictionary, or compiled bytecode).

The first time you pass a literal or string to `expr` or `llength`, Tcl parses it once and caches the internal representation so subsequent operations run directly on native data without re-parsing.

**Shimmering** happens when you alternate between incompatible interpretations of the same value -- for example, treating a value as a list and then as a dictionary, or repeatedly manipulating a number with `string` commands and then feeding it back to `expr`.
Tcl discards the old cached internal representation and builds the new one.
Shimmering never changes the observable result of a program (EIAS guarantees identical behavior), though avoiding unnecessary back-and-forth conversions keeps tight loops fast.

~~~~exercism/advanced
There is an undocumented Tcl command to view the internal representation of a **value**: `tcl::unsupported::representation`.
This can be used to demonstrate shimmering in action: note the object pointer does not change but the type ("value is a ...") keeps changing.

```none
$ tclsh
% set myvar "first 123 second 456 answer 42"
first 123 second 456 answer 42
% tcl::unsupported::representation $myvar
value is a pure string with a refcount of 4, object pointer at 0x7a2482d610, string representation "first 123 sec..."

% llength $myvar
6
% tcl::unsupported::representation $myvar
value is a list with a refcount of 4, object pointer at 0x7a2482d610, internal representation 0x7a250fb110:0x0, string representation "first 123 sec..."

% dict get $myvar answer
42
% tcl::unsupported::representation $myvar
value is a dict with a refcount of 4, object pointer at 0x7a2482d610, internal representation 0x7a25136410:0x0, string representation "first 123 sec..."

% join $myvar :
first:123:second:456:answer:42
% tcl::unsupported::representation $myvar
value is a list with a refcount of 4, object pointer at 0x7a2482d610, internal representation 0x7a25234610:0x0, string representation "first 123 sec..."

% string range $myvar 0 end
first 123 second 456 answer 42
% tcl::unsupported::representation $myvar
value is a string with a refcount of 4, object pointer at 0x7a2482d610, internal representation 0x7a250fe190:0x0, string representation "first 123 sec..."
```
~~~~

### Two Classic EIAS Pitfalls

1. **Numeric vs. string equality**: `"01"`, `"1"`, and `"1.0"` are numerically equal (`==` in `expr`), but they are different strings (`eq` in `expr` or `string equal`):

```tcl
set a "01"
set b "1"
puts [expr {$a == $b}]
# => 1
puts [expr {$a eq $b}]
# => 0
```

2. **Leading zeros in modern Tcl**: In Tcl 9, numbers with leading zeros such as `"08"` or `"0042"` are parsed as decimal integers by `expr`, not octal. Explicit octal literals use the `0o` prefix (such as `0o755`), hexadecimal uses `0x`, and binary uses `0b`.

For deeper community discussion of Tcl's value model, see the Tcler's Wiki page on [Everything is a string][eias-wiki].

[history]: https://www.tcl-lang.org/about/history.html
[tcl-war]: https://vanderburg.org/OldPages/Tcl/war/
[eias-wiki]: https://wiki.tcl-lang.org/page/Everything+is+a+string
