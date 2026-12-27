#!/bin/bash
# This script calculates simple interest given principal,
# annual rate of interest and time period in years.
# Do not use this in production. Sample purpose only.
# Author: Upkar Lidder (IBM)
# Additional Authors: indiraberkinbaykyzy-max
# Input: p (principal), t (years), r (annual percentage rate)
# Output: simple interest = p*t*r/100
set -e
echo "Enter the principal:"
read -r p
echo "Enter time period in years:"
read -r t
echo "Enter rate of interest per year:"
read -r r
for value in "$p" "$t" "$r"; do
  [[ "$value" =~ ^[0-9]+([.][0-9]+)?$ ]] || exit 2
done
s=$(echo "scale=2; $p * $t * $r / 100" | bc)
echo "The simple interest is: "
echo "$s"
