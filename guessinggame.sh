#!/bin/bash

# Guessing Game Project

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

check_guess() {
    if [ "$1" -lt "$2" ]; then
        echo "Your guess is too low. Try again!"
        return 1
    elif [ "$1" -gt "$2" ]; then
        echo "Your guess is too high. Try again!"
        return 1
    else
        echo "Congratulations! You guessed the correct number!"
        return 0
    fi
}

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

correct_number=$(count_files)

while true; do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative integer."
        continue
    fi

    if check_guess "$guess" "$correct_number"; then
        break
    fi
done

echo "Thank you for playing!"
