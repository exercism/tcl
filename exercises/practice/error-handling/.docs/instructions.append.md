# Instructions append

## The task

Implement two procedures.

- `custom_error_message message` raises an error, and `message` is the error message.
- `handle_error script` runs the given script and returns a string that describes what happened:

  | When the script…                  | return               |
  | --------------------------------- | -------------------- |
  | divides by zero                   | `"division by zero"`    |
  | opens a file that does not exist  | `"file does not exist"` |
  | calls a proc that does not exist  | `"proc does not exist"` |
  | raises any other error            | `"unknown error"`       |
  | succeeds                          | `"success"`             |
