#!/usr/bin/env python3

INPUT_SIZE = 1000

# Create a completely random array
# - Every element is random between 1 and 65535
# - No patterns or constraints

import random

# Generate the array initialization
print("int in[INPUT_SIZE] = {")
for i in range(INPUT_SIZE):
    print(random.randint(1, 65535), end="")
    if i < INPUT_SIZE - 1:
        print(", ", end="")
    if (i + 1) % 20 == 0:  # New line every 20 numbers for readability
        print()
print("};") 