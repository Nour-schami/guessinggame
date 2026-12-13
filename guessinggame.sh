#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

number=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$number" ]; then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$number" ]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! Your guess is correct!"
        break
    fi
done