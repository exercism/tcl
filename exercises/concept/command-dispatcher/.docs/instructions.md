# Instructions

You are building a small command dispatcher that assembles argument lists dynamically and forwards them to Tcl commands safely.
Your goal is to use Tcl's `{*}` expansion operator rather than `eval` so that elements with spaces, `$`, or `[...]` are never re-parsed.

## 1. Merge two lists

Implement `mergeLists first second` to return a single list containing all elements of `first` followed by all elements of `second`:

```tcl
mergeLists {a b} {c d}
# => a b c d
```

## 2. Append multiple items

Implement `appendItems baseList items` to append each element of `items` individually to `baseList` and return the updated list:

```tcl
appendItems {red green} {blue yellow}
# => red green blue yellow
```

## 3. Sort with optional flags

Implement `sortWithOptions options items` to sort `items` using `lsort`, passing every flag in `options` before `items`.
`options` may be empty (`{}`), contain a single flag (`{-decreasing}`), or contain multiple flags (`{-integer -decreasing}`):

```tcl
sortWithOptions {} {cherry apple banana}
# => apple banana cherry
sortWithOptions {-integer -decreasing} {10 2 30 4}
# => 30 10 4 2
```

## 4. Dispatch a command with an argument list

Implement `dispatch cmd argList` to invoke `cmd` with each element of `argList` as an individual argument and return the result:

```tcl
dispatch lrange {{10 20 30 40} 1 2}
# => 20 30
```

Arguments containing `$`, `[...]`, or spaces must be passed literally without re-evaluation.

## 5. Run a pre-built command-and-args list

Implement `runCommandList cmdSpec` to execute a non-empty list whose first element is the command name and whose remaining elements are its arguments:

```tcl
runCommandList {lindex {a b c d} 2}
# => c
```
