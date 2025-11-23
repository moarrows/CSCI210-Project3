#!/bin/bash

make
cp rsh test_cases/rsh
mkdir -p results

for i in {01..10}; do
    echo "test${i}"
    (cd test_cases; ./rsh < test"${i}".in 2>/dev/null > ../results/test"${i}".out)
    diff results/test"${i}".out test_cases/test"${i}".out
done

(cd test_cases; rm -r a b c d e f g f1.txt f2.txt f3.txt f4.txt f10.txt)