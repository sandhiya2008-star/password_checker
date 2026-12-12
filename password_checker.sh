#!/bin/bash

echo "===================================="
echo "      PASSWORD STRENGTH CHECKER"
echo "===================================="

read -s -p "Enter your password: " password
echo

score=0

if [ ${#password} -ge 8 ]; then
    ((score++))
else
    echo "Suggestion: Use at least 8 characters."
fi

if [[ "$password" =~ [A-Z] ]]; then
    ((score++))
else
    echo "Suggestion: Add an uppercase letter."
fi

if [[ "$password" =~ [a-z] ]]; then
    ((score++))
else
    echo "Suggestion: Add a lowercase letter."
fi

if [[ "$password" =~ [0-9] ]]; then
    ((score++))
else
    echo "Suggestion: Add a number."
fi

if [[ "$password" =~ [^a-zA-Z0-9] ]]; then
    ((score++))
else
    echo "Suggestion: Add a special character."
fi

echo
echo "========== RESULT =========="

if [ $score -le 2 ]; then
    echo "Password Strength: WEAK"
elif [ $score -le 4 ]; then
    echo "Password Strength: MEDIUM"
else
    echo "Password Strength: STRONG"
fi

echo "Score: $score / 5"
echo "============================"

