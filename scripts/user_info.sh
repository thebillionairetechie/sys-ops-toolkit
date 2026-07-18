#!/bin/bash
# Task A: User Info Script
echo "This script accepts basic user information."
echo "Enter your details as follows."

# 1. Collect inputs
read -p "Name: " user_name
read -p "Age: " user_age
read -p "Country: " user_country

# 2. Validate First: This checks for empty answers
if [[ -z "$user_name" || -z "$user_age" || -z "$user_country" ]]; then
	echo "Error: All fields are required"
	exit 1 # Exits the script with an error status
fi
# 3. Validate Second: That age is a number
if [[ ! "$user_age" =~ ^[0-9]+$ ]]; then
	echo "Error: Age must be a positive number!"
	exit 1
fi

# 4. First Greeting
echo "Hi, ${user_name}! Delighted to meet you."

# 5. Separating different ages into different categories
if [ $user_age -lt 18 ]; then
        echo "Oops, you are a minor."
elif [[ $user_age -ge 18 && $user_age -le 65 ]]; then
        echo "Adult."
else
        echo "Senior."
fi
