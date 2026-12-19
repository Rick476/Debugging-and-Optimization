#!/bin/bash

# Simple Interest Calculator
# Author: Richard Lyttle

echo "================================"
echo "    Simple Interest Calculator"
echo "================================"

# Get user input
read -p "Enter the principal amount: " principal
read -p "Enter the annual interest rate (%): " rate
read -p "Enter the time period (years): " time

# Validate input
for value in "$principal" "$rate" "$time"; do
    if ! [[ "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
        echo "Error: Please enter valid non-negative numbers."
        exit 1
    fi
done

# Calculate simple interest
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" \
    'BEGIN {printf "%.2f", (p * r * t) / 100}')

# Display result
echo "================================"
echo "Principal Amount: $principal"
echo "Annual Interest Rate: $rate%"
echo "Time Period: $time years"
echo "Simple Interest: $interest"
echo "================================"
