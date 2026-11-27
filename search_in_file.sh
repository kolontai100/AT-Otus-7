#!/usr/bin/env bash

file=""
search=""

while [ $# -gt 0 ]; do
    case "$1" in
        --file)
            file=$2
            shift 2
            ;;
        --search)
            search=$2
            shift 2
            ;;
        *)
            echo "Неизвестный параметр: $1"
            exit 1
            ;;
    esac
done

if [ -z "$file" ] || [ -z "$search" ]; then
    echo "Использование: search_in_file.sh --file <путь к файлу> --search <строка>"
    exit 1
fi

if [ ! -e "$file" ]; then
    echo "Файл не найден: $file"
    exit 1
fi

count=$(grep -c -- "$search" "$file")

full_path="$file"
if [[ "$file" != /* ]]; then
    full_path="$PWD/$file"
fi

if [ "$count" -eq 0 ]; then
    echo "Не найдено ни одного совпадения в файле $full_path"
else
    echo "Найдено совпадений: $count"
fi