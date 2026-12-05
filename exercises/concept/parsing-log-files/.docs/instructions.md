# Instructions

In this exercise you'll parse and clean up somewhat messy log files using regular expressions.

You have five tasks, each implemented as a procedure.

## 1. Check whether a log line is valid

Implement the `isValidLine` procedure to check whether a log line starts with one of the following prefixes:

- `[TRC]`
- `[DBG]`
- `[INF]`
- `[WRN]`
- `[ERR]`
- `[FTL]`

It takes a string `line` and returns `1` if the line is valid or `0` otherwise.

```tcl
isValidLine {[ERR] A problem occurred.}
# => 1
isValidLine {INFO: Starting up.}
# => 0
```

## 2. Split a log line on custom separators

Implement the `splitLogLine` procedure to split a log line into a list of parts.
A separator starts with `<`, ends with `>`, and has zero or more characters from `~`, `*`, `=`, and `-` in between.

It takes a string `line` and returns a list of substrings.

```tcl
splitLogLine {section1<*>section2<~~~>section3}
# => section1 section2 section3
```

## 3. Count lines with quoted passwords

Implement the `countQuotedPasswords` procedure to count how many log lines contain the word `password` (case-insensitive) inside double quotes.
Other text may appear before or after `password` inside the quotes.

It takes a list of strings `lines` and returns the integer count of matching lines.

```tcl
countQuotedPasswords {
    {[INF] "passWord" field is required}
    {[ERR] Missing password field}
}
# => 1
```

## 4. Remove end-of-line markers

Implement the `removeEndOfLineText` procedure to remove every occurrence of `end-of-line` followed immediately by one or more digits.

It takes a string `line` and returns the cleaned string.

```tcl
removeEndOfLineText {end-of-line42 Warning: low disk end-of-line7}
# =>  Warning: low disk 
```

## 5. Tag lines with user names

Implement the `tagWithUserName` procedure to detect lines that mention a user and prefix them with `[USR] <username> `.
A user mention consists of the word `User` followed by one or more whitespace characters and a username (one or more non-whitespace characters).

If `line` does not contain a user mention, return `line` unchanged.

```tcl
tagWithUserName {[WRN] User Alice logged in}
# => [USR] Alice [WRN] User Alice logged in
tagWithUserName {[INF] System started}
# => [INF] System started
```
