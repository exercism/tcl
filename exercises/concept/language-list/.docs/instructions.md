# Instructions

In this exercise, you will implement a set of helpers to manage a list of programming languages you want to learn.

## 1. Create a new language list

Define a procedure `newList` that takes no arguments and returns an empty list:

```tcl
newList
# => {}
```

## 2. Add a language to the list

Define a procedure `addLanguage` that takes a list of languages and a new language name, and returns a list with the new language appended at the end:

```tcl
addLanguage {Tcl Python} "Elixir"
# => Tcl Python Elixir
```

## 3. Remove a language from the list

Define a procedure `removeLanguage` that takes a list of languages and a language name, and returns a list with all exact occurrences of that language removed:

```tcl
removeLanguage {Tcl Python Elixir} "Python"
# => Tcl Elixir
```

Be careful that characters such as `*` or `?` in the language name are matched literally, not as glob wildcards.

## 4. Access languages by position

Define three procedures to inspect elements and slices of a list:

- `firstLanguage languages`: returns the first language in the list (or `""` if the list is empty).
- `lastLanguage languages`: returns the last language in the list (or `""` if the list is empty).
- `sliceLanguages languages first last`: returns a sublist from index `first` through index `last`, inclusive.

```tcl
firstLanguage {Tcl Elixir Rust}
# => Tcl

lastLanguage {Tcl Elixir Rust}
# => Rust

sliceLanguages {Tcl Python Elixir Rust Go} 1 3
# => Python Elixir Rust
```

## 5. Insert and replace languages

Define two procedures to update a list at a given index:

- `insertLanguage languages index lang`: returns a new list with `lang` inserted before `index`.
- `replaceLanguage languages index lang`: returns a list with the element at `index` replaced by `lang`.

```tcl
insertLanguage {Tcl Elixir Rust} 1 "Python"
# => Tcl Python Elixir Rust

replaceLanguage {Tcl Python Rust} 1 "Elixir"
# => Tcl Elixir Rust
```

## 6. Count, sort, and reverse languages

Define three procedures to summarize and reorder a list:

- `countLanguages languages`: returns the number of languages in the list.
- `sortLanguages languages`: returns a new list sorted alphabetically.
- `reverseLanguages languages`: returns a new list with the languages in reverse order.

```tcl
countLanguages {Tcl Python Elixir Rust}
# => 4

sortLanguages {Tcl Python Elixir Rust}
# => Elixir Python Rust Tcl

reverseLanguages {Tcl Python Elixir Rust}
# => Rust Elixir Python Tcl
```

## 7. Split the first language from the rest

Define a procedure `splitFirstLanguage` that takes a list of languages and returns a two-element list containing:

1. The first language (or `""` if the list is empty).
2. A list of all remaining languages (or `{}` if none remain).

```tcl
splitFirstLanguage {Tcl Python Elixir}
# => Tcl {Python Elixir}

splitFirstLanguage {}
# => {} {}
```
