#!/bin/bash

read -p "Enter the path:: " a
path=$a
checker=$(cd /$path)
echo "$checker"



