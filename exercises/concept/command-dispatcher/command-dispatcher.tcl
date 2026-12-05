# Implement the Command Dispatcher procedures using Tcl's `{*}` expansion operator.

# 1. mergeLists first second
#    Return a single list containing all elements of `first` followed by all
#    elements of `second`.
proc mergeLists {first second} {
    # expand both lists into `list` using {*}
}

# 2. appendItems baseList items
#    Append every element of `items` individually to `baseList` and return the
#    resulting list.
proc appendItems {baseList items} {
    # use `lappend` with {*}
}

# 3. sortWithOptions options items
#    Sort `items` with `lsort`, expanding `options` (which may be empty or
#    contain one or more flags) before `items`.
proc sortWithOptions {options items} {
    # pass {*}$options before $items to `lsort`
}

# 4. dispatch cmd argList
#    Invoke `cmd` with each element of `argList` as an individual argument
#    without re-parsing strings via `eval`.
proc dispatch {cmd argList} {
    # invoke $cmd with {*}$argList
}

# 5. runCommandList cmdSpec
#    Execute a list whose first element is a command name and whose remaining
#    elements are its arguments.
proc runCommandList {cmdSpec} {
    # expand cmdSpec directly as the command and its arguments
}
