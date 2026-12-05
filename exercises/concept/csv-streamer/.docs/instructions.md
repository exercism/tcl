# Instructions

You are building a streaming CSV utility for a data-processing pipeline.
Your utility must open files with explicit encodings and line-ending settings, stream rows without loading huge files needlessly, and always close channels with `try ... finally`.

## 1. Read a file with explicit encoding

Implement `readFileText` taking `path` and an optional `encoding` (defaulting to `"utf-8"`).
Open `path` for reading, configure `-encoding` and `-profile strict`, read the entire file with `read`, and return its text.
Close the channel in a `try ... finally` block.

```tcl
readFileText "sample.csv"
# => "name,city\nAda,London\n"
```

## 2. Write CSV lines with line-ending translation

Implement `writeCsvLines` taking `path`, a list `lines`, and an optional `translation` (defaulting to `"lf"`).
Open `path` for writing, configure `-encoding utf-8`, `-profile strict`, and `-translation $translation`, write each line with `puts`, flush the channel, and close it in `try ... finally`.

```tcl
writeCsvLines "out.csv" [list "id,name" "1,Ada"] "lf"
```

## 3. Count non-empty data lines

Implement `countDataLines` taking `path`.
Stream `path` line by line using `gets` inside `try ... finally`, and return the number of lines that remain non-empty after `string trim`.

```tcl
countDataLines "data.csv"
# => 3
```

## 4. Filter and stream CSV rows

Implement `filterCsvRows` taking `inPath`, `outPath`, and `prefix`.
Stream `inPath` line by line with `gets`, writing the header (the first line, if the file is non-empty) and every subsequent line that starts with `prefix` to `outPath` (using UTF-8, `-profile strict`, and `-translation lf`).
Return the total number of rows written (including the header), and ensure both channels are closed via `try ... finally`.

```tcl
filterCsvRows "in.csv" "out.csv" "eng,"
# => 3
```

## 5. Copy a binary stream

Implement `copyStream` taking `inPath` and `outPath`.
Open `inPath` in binary read mode (`"rb"`) and `outPath` in binary write mode (`"wb"`), copy all bytes with `chan copy`, and return the number of bytes copied while closing both channels in `try ... finally`.
