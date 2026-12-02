#!/usr/bin/env python3

INPUT_SIZE = 32

# Create a completely random array
# - Every element is random between 1 and 65535
# - No patterns or constraints

import random

# Generate the array initialization
print("int in[INPUT_SIZE][INPUT_SIZE] = {")
for i in range(INPUT_SIZE):
    print("    {", end="")
    for j in range(INPUT_SIZE):
        print(random.randint(1, 65535), end="")
        if j < INPUT_SIZE - 1:
            print(", ", end="")
    print("}," if i < INPUT_SIZE - 1 else "}")
print("};") 