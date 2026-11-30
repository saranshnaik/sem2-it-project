#!/bin/sh
# Smoke test: build the image, run a short session (mkdir/touch/gedit/cat/ls/exit), check non-root.
set -eu

IMG="${IMG:-fss:smoke}"

[ "${SKIP_BUILD:-0}" = "1" ] || docker build -t "$IMG" .

# The program loops forever on end-of-input, so the session must end with "exit".
out="$(printf 'mkdir documents\ncd documents\ntouch notes.txt\ngedit notes.txt\nhello from the simulator\ncat notes.txt\ncd /\nls\nexit\n' | timeout 30 docker run -i --rm "$IMG")" \
  || { echo "FAIL: session did not exit cleanly"; exit 1; }

printf '%s\n' "$out" | grep -q "hello from the simulator" || { echo "FAIL: file content not shown"; exit 1; }
printf '%s\n' "$out" | grep -q "documents"                || { echo "FAIL: directory not listed"; exit 1; }

uid="$(docker run --rm --entrypoint id "$IMG" -u)"
[ "$uid" != "0" ] || { echo "FAIL: container runs as root"; exit 1; }

echo "PASS: smoke test (uid=$uid)"
