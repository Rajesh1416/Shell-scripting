#!/bin/bash

read -p "enter first number:: " a
read -p "enter second number:: " b

echo "Before swap"
echo "a = $a"
echo "b = $b"

a=$((a+b)) #11
b=$((a-b)) #5
a=$((a-b)) #6
echo "after swap"
echo "a = $a"
echo "b = $b"