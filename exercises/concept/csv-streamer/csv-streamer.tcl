# Implement the procedures for CSV Streamer below.
#
# Practice opening, configuring, reading, writing, copying, and safely closing
# file channels with `open`, `close`, `gets`, `read`, `puts`, `flush`, and `chan`.

# 1. readFileText path ?encoding?
#    Open path for reading, configure the channel with -encoding $encoding
#    (defaulting to "utf-8") and -profile strict, read the full contents with
#    `read`, and return the text. Always close the channel in a `try ... finally` block.
proc readFileText {path {encoding "utf-8"}} {
    # open path, configure encoding and -profile strict, read, and close in finally
}

# 2. writeCsvLines path lines ?translation?
#    Open path for writing, configure -encoding utf-8, -profile strict, and
#    -translation $translation (defaulting to "lf"), write each element of lines
#    using `puts`, call `flush`, and close the channel in `try ... finally`.
proc writeCsvLines {path lines {translation "lf"}} {
    # open path for writing, configure channel, write lines, flush, and close in finally
}

# 3. countDataLines path
#    Stream path line by line with `gets` (closing the channel in `try ... finally`)
#    and return the count of non-empty lines (ignoring lines that are empty after
#    `string trim`).
proc countDataLines {path} {
    # open path, loop with gets, count non-blank trimmed lines, and close in finally
}

# 4. filterCsvRows inPath outPath prefix
#    Stream inPath line by line and write the header (first line, if present)
#    plus any subsequent line starting with prefix to outPath using UTF-8,
#    -profile strict, and -translation lf. Return the number of rows written
#    (including the header). Close both channels safely with `try ... finally`.
proc filterCsvRows {inPath outPath prefix} {
    # open inPath and outPath, stream with gets, copy header and matching rows
}

# 5. copyStream inPath outPath
#    Open inPath in binary read mode ("rb") and outPath in binary write mode
#    ("wb"), copy the data with `chan copy`, and return the number of bytes copied.
#    Close both channels safely with `try ... finally`.
proc copyStream {inPath outPath} {
    # open binary channels, use chan copy, close both in finally
}
