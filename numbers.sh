#!/usr/bin/env bash

if [ $# -ne 1 ]; then
    echo "Использование: numbers.sh <число>"
    exit 1
fi

n=$1

if ! [[ "$n" =~ ^[0-9]+$ ]]; then
    echo "Аргумент должен быть целым числом"
    exit 1
fi

mid=$((n / 2))

mult=1
for (( i=1; i<=mid; i++ )); do
    mult=$((mult * i))
done

# у нечётного числа середину пропускаем, поэтому старт суммы на 2 больше середины
if [ $((n % 2)) -eq 0 ]; then
    start=$((mid + 1))
else
    start=$((mid + 2))
fi

sum=0
for (( i=start; i<=n; i++ )); do
    sum=$((sum + i))
done

echo "mult: $mult"
echo "sum: $sum"