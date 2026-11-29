#!/bin/bash

# Prompt the user to enter a PIN or password.
echo "Enter your pin number"

# Read the value silently so it is not displayed while typing.
read -s PASSWORD

# Display the value entered by the user.
echo "The password is $PASSWORD"