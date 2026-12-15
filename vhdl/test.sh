#!/usr/bin/env bash
# Tests your project 1 chips.
#   vhdl/test.sh            test every chip
#   vhdl/test.sh not_gate   test one chip
cd "$(dirname "$(readlink -f "$0")")/.." || exit 1

# GHDL lives in the "vhdl" distrobox container, so re-run this script in there.
if ! command -v ghdl >/dev/null; then
    exec distrobox enter vhdl -- "$PWD/vhdl/test.sh" "$@"
fi

# Build order: each chip can use the ones before it.
chips=(not_gate and_gate or_gate xor_gate mux dmux
       not16 and16 or16 mux16
       or8way mux4way16 mux8way16 dmux4way dmux8way)

if [ $# -gt 0 ] && [[ " ${chips[*]} " != *" $1 "* ]]; then
    echo "Unknown chip: $1"
    echo "Chips: ${chips[*]}"
    exit 2
fi

build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
ghdl_flags=(--std=08 --workdir="$build" -Wall -Werror)

ghdl -a "${ghdl_flags[@]}" vhdl/1/nand_gate.vhd vhdl/1/tests/cmp_reader.vhd || exit 1

passed=0 total=0
for chip in "${chips[@]}"; do
    file=vhdl/1/$chip.vhd
    wanted=$([ $# -eq 0 ] || [ "$1" = "$chip" ] && echo yes)
    log=$build/$chip.log
    result=

    # Project 1 rule: only nand_gate and chips you have built, no built-in logic.
    banned=$(sed 's/--.*//' "$file" | grep -niwE 'and|or|not|xor|nand|nor|xnor|when|select|process')

    if ! sed 's/--.*//' "$file" | grep -qE '<=|port +map'; then
        result="still blank"
        : >"$log"
    elif [ -n "$banned" ]; then
        result="uses built-in logic; use nand_gate and your own chips instead"
        echo "$banned" | sed "s|^|  $file:|" >"$log"
    elif ! ghdl -a "${ghdl_flags[@]}" "$file" >"$log" 2>&1; then
        result="does not compile"
    elif [ -n "$wanted" ]; then
        tb=${chip}_tb
        { ghdl -a "${ghdl_flags[@]}" "vhdl/1/tests/$tb.vhd" &&
          ghdl -e "${ghdl_flags[@]}" -o "$build/$tb" "$tb" &&
          "$build/$tb"; } >"$log" 2>&1
    fi

    if [ -n "$wanted" ]; then
        total=$((total + 1))
        cat "$log"
        if [ -n "$result" ]; then
            echo "FAIL $chip ($result)"
        elif grep -q "^PASS $chip " "$log"; then
            passed=$((passed + 1))
        elif ! grep -q "^FAIL $chip " "$log"; then
            echo "FAIL $chip (test did not finish)"
        fi
        [ $# -gt 0 ] && break
    fi
done

echo "$passed of $total passed"
[ "$passed" -eq "$total" ]
