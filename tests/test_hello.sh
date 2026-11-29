#!/bin/sh
# Tests for story 01-hello-file. Runs from any current directory.

unset CDPATH
root=$(cd -- "$(dirname -- "$0")/.." && pwd) || exit 1
file=$root/hello.txt
status=0

pass() {
    printf 'PASS %s: %s\n' "$1" "$2"
}

fail() {
    printf 'FAIL %s: %s\n' "$1" "$2"
    status=1
}

# TC-01: hello.txt exists at the repository root.
desc='hello.txt exists at the repository root'
if [ -f "$file" ]; then
    pass TC-01 "$desc"
else
    fail TC-01 "$desc"
fi

# TC-02: content is exactly "Hello, reader!" followed by one newline.
# cmp compares bytes; command substitution would strip trailing newlines.
desc='hello.txt content is exactly "Hello, reader!" followed by a newline'
if [ -f "$file" ] && printf 'Hello, reader!\n' | cmp -s - "$file"; then
    pass TC-02 "$desc"
else
    fail TC-02 "$desc"
fi

exit "$status"
