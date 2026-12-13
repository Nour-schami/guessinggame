#!/bin/bash

# Function: count regular files in the current directory
count_files() {
    find . -maxdepth 1 -type f -printf '.' | wc -c
}

number=$(count_files)
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Loop: keep asking until the correct answer
while true; do
    echo "Enter your guess:"
    read -r guess || exit 1

    # If statement: validate the user's input
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a non-negative integer."
        continue
    fi

    # Remove unnecessary leading zeros
    while [[ "$guess" == 0* && "$guess" != "0" ]]; do
        guess=${guess#0}
    done

    if [[ "$guess" == "$number" ]]; then
        echo "Congratulations! Your guess is correct!"
        break
    elif [[ ${#guess} -gt ${#number} ]] || [ "$guess" -gt "$number" ]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Your guess is too low. Try again!"
    fi
done