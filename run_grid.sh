#!/usr/bin/env bash

url=""
browser=""
version=""

while [ $# -gt 0 ]; do
    case "$1" in
        --url)
            url=$2
            shift 2
            ;;
        --browser)
            browser=$2
            shift 2
            ;;
        --version)
            version=$2
            shift 2
            ;;
        *)
            echo "Неизвестный параметр: $1"
            exit 1
            ;;
    esac
done

if [ -z "$url" ] || [ -z "$browser" ] || [ -z "$version" ]; then
    echo "Использование: run_grid.sh --url <стенд> --browser <chrome|firefox> --version <версия>"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$SCRIPT_DIR/grid-tests" || exit 1

mvn test -DbaseUrl="$url" -Dbrowser="$browser" -DbrowserVersion="$version"