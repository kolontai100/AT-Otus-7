#!/usr/bin/env bash

files=()
extension=""
replacement=""

while [ $# -gt 0 ]; do
    case "$1" in
        --file)
            files+=("$2")
            shift 2
            ;;
        --extension)
            extension=$2
            shift 2
            ;;
        --replacement)
            replacement=$2
            shift 2
            ;;
        *)
            echo "Неизвестный параметр: $1"
            exit 1
            ;;
    esac
done

if [ ${#files[@]} -eq 0 ] || [ -z "$extension" ] || [ -z "$replacement" ]; then
    echo "Использование: ext_replacement.sh --file <файл> ... --extension <старое расширение> --replacement <новое>"
    exit 1
fi

for f in "${files[@]}"; do
    if [ ! -e "$f" ]; then
        echo "Файл не найден: $f" >&2
        continue
    fi

    current="${f##*.}"
    new="$f"

    if [ "$current" = "$extension" ]; then
        base="${f%.*}"
        new="${base}.${replacement}"
        mv -- "$f" "$new"
    fi

    if [[ "$new" = /* ]]; then
        echo "$new"
    else
        echo "$PWD/$new"
    fi
done