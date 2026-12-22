#!/bin/bash
TIMEFORMAT='%R'

for sort in sort1 sort2 sort3; do
    for type in sorted random reversed; do
        for size in 5000 10000 50000; do
            file="${type}${size}.txt"
            t=$( { time ./$sort $file > /dev/null 2>&1; } 2>&1 )
            echo "$sort  $file  $t seconds"
        done
    done
    echo ""
done
