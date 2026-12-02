#!/usr/bin/env python3

INPUT_SIZE = 16

# Create completely random arrays
# - Every element is random between 1 and 255 (since read(0, &in1[i][j], 1) reads 1 byte)
# - No patterns or constraints

import random

# Open a file to write the output
with open(f'matmul_arrays_{INPUT_SIZE}.c', 'w') as f:
    # Generate the first array initialization
    f.write("int in1[INPUT_SIZE][INPUT_SIZE] = {\n")
    for i in range(INPUT_SIZE):
        f.write("    {")
        for j in range(INPUT_SIZE):
            f.write(str(random.randint(1, 255)))
            if j < INPUT_SIZE - 1:
                f.write(", ")
        f.write("}," if i < INPUT_SIZE - 1 else "}")
        f.write("\n")
    f.write("};\n\n")

    # Generate the second array initialization
    f.write("int in2[INPUT_SIZE][INPUT_SIZE] = {\n")
    for i in range(INPUT_SIZE):
        f.write("    {")
        for j in range(INPUT_SIZE):
            f.write(str(random.randint(1, 255)))
            if j < INPUT_SIZE - 1:
                f.write(", ")
        f.write("}," if i < INPUT_SIZE - 1 else "}")
        f.write("\n")
    f.write("};\n")

print("Random arrays generated and saved to matmul_arrays.c") 