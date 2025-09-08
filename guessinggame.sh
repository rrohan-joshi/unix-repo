#!/bin/bash

function get_guess {
    read guess
}

file_count=$(ls -A1 | wc -l)

echo "Welcome to the guessing game!"

while true; do
    echo -e "\nHow many files are in the current directory? Please enter your guess:"
    get_guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "That's not a valid number. Please try again."
        continue
    fi

    if [[ $guess -lt $file_count ]]; then
        echo "Your guess is too low. Try again."
    elif [[ $guess -gt $file_count ]]; then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done
