echo "Enter the first number"
read Number1

echo "Enter the second number"
read Number2

if [ "$Number1" -gt "$Number2" ]; then
    echo "The $Number1 geater then $Number2"
else
    echo "The $Number2 geater then $Number1"
fi