# Instructions

You are building a template formatter and documentation helper for a developer CLI tool.
Depending on the situation, your formatter must either preserve placeholder syntax literally or evaluate variables, commands, and escape sequences into a final string.

You have five tasks to implement.

## 1. Return a literal placeholder template

Define the `literalTemplate` procedure that takes no arguments and returns the exact template text `Hello, $user! Run [status] for details.` without substituting `$user` or `[status]`.

```tcl
literalTemplate
# => Hello, $user! Run [status] for details.
```

## 2. Format a personalized greeting

Define the `formatGreeting` procedure that takes a `name` argument and returns `Hello, <name>! Your name has <length> characters.` (always using plural `characters`).

```tcl
formatGreeting "Ada"
# => Hello, Ada! Your name has 3 characters.
```

## 3. Build a backup filename

Define the `backupFilename` procedure that takes a `prefix` argument and returns `<prefix>_backup.txt`.

```tcl
backupFilename "config"
# => config_backup.txt
```

## 4. Format a two-line receipt

Define the `formatReceipt` procedure that takes an `item` and a `price`, and returns a two-line receipt where:

- The first line is `Item: "<item>"` with literal double quotes around the item name.
- The second line starts with `Cost:` followed by a tab character (`\t`), a literal dollar sign (`$`), the price, a space, and a literal `[paid]` tag (with no trailing newline).

```tcl
formatReceipt "Widget" 12
# => Item: "Widget"
# => Cost:	$12 [paid]
```

## 5. Format an uppercase badge

Define the `formatBadge` procedure that takes a `label` argument and returns the uppercased label wrapped in literal square brackets.

```tcl
formatBadge "urgent"
# => [URGENT]
```
