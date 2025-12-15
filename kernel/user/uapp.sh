#!/bin/sh
# Generate uapp.S from a list of ELF payloads.
# Usage: gen_uapp.sh uapp.S app1.elf [app2.elf ...]

set -eu

if [ "$#" -lt 2 ]; then
    echo "Usage: $0 OUTPUT ELF..." 1>&2
    exit 1
fi

output=$1
shift 1

cleanup() {
    rm -f "$table_tmp" "$payload_tmp"
}

table_tmp=$(mktemp)
payload_tmp=$(mktemp)
trap cleanup INT TERM EXIT

for elf in "$@"; do
    base=$(basename "$elf")
    name=${base%.elf}
    label=$(printf '%s' "$name" | tr -c '0-9A-Za-z_' '_')
    if [ -z "$label" ]; then
        label="app"
    fi
    case $label in
        [0-9]*) label="_${label}" ;;
    esac
    label=".L${label}"

    printf '    .quad %s - .Luapp_table\n' "$label" >>"$table_tmp"
    {
        printf '%s\n' "$label:"
        printf '    .incbin "%s"\n' "$elf"
        printf '\n'
    } >>"$payload_tmp"
done

printf '    .quad 0\n' >>"$table_tmp"
printf '.Lend:\n' >>"$payload_tmp"

{
    printf '.section .uapp\n'
    printf '    .ascii "UAPP\\0"\n'
    printf '    # uapp table: offset of app1, offset of app2, ..., 0\n'
    printf '.Luapp_table:\n'
    cat "$table_tmp"
    printf '\n'
    cat "$payload_tmp"
} >"$output"

trap - INT TERM EXIT
cleanup
