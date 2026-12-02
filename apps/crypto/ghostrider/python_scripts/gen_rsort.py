#!/usr/bin/env python3

INPUT_SIZE = 64

# Create a completely random array
# - Every element is random between 1 and 65535
# - No patterns or constraints

import random

# Open a file to write the output
with open('rsort_array.c', 'w') as f:
    # Generate the array initialization
    f.write("int in[INPUT_SIZE] = {\n")
    f.write("    ")
    for i in range(INPUT_SIZE):
        f.write(str(random.randint(1, 65535)))
        if i < INPUT_SIZE - 1:
            f.write(", ")
        if (i + 1) % 16 == 0 and i < INPUT_SIZE - 1:  # New line every 16 numbers for readability
            f.write("\n    ")
    f.write("\n};\n")

print("Random array generated and saved to rsort_array.c") 