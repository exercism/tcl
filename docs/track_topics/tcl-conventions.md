# Tcl conventions

- The track does not have a dedicated Tcl style guide yet (`README.md` has an unfinished placeholder).
- Follow the 4-space indentation configured in `config.json` (`online_editor.indent_style`: `"space"`, `online_editor.indent_size`: `4`).
- Exercises must use only Tcl core libraries.
- Stub files should define every expected procedure and `throw {NOT_IMPLEMENTED} "Implement this procedure."`.
- Match the surrounding file's established style.
- Avoid unnecessary dependencies and unrelated rewrites.
- Preserve LF line endings.

## Diagnostic output

`tcltest` compares the `-body` return value against `-result` (none of the track's test files use `-output`), so `puts stderr ...` can be used for temporary debugging without affecting test assertions.
Prefer `puts stderr ...` over `puts ...` to keep diagnostic output separate from standard output.
Remove temporary diagnostic output before finishing unless the user explicitly asks to retain it.
