#!/usr/bin/env python3

INPUT_SIZE = 32

# Create a more complex graph structure
# - Main path: 0->1->2->...->31 with weight 1
# - Additional paths with varying weights
# - Some random connections to make it more interesting

import random

# Initialize the adjacency matrix with disconnected edges
matrix = [[65535] * INPUT_SIZE for _ in range(INPUT_SIZE)]

# Main path
for i in range(INPUT_SIZE - 1):
    matrix[i][i + 1] = 1

# Add some alternative paths with varying weights
for i in range(0, INPUT_SIZE - 2, 4):
    # Add a shortcut path with weight 2
    matrix[i][i + 2] = 2

# Add some random connections with higher weights
for _ in range(50):
    i = random.randint(0, INPUT_SIZE - 1)
    j = random.randint(0, INPUT_SIZE - 1)
    if i != j and matrix[i][j] == 65535:
        matrix[i][j] = random.randint(3, 10)

# Generate the array initialization
print("int in[INPUT_SIZE][INPUT_SIZE] = {")
for i in range(INPUT_SIZE):
    print("    {", end="")
    for j in range(INPUT_SIZE):
        print(matrix[i][j], end="")
        if j < INPUT_SIZE - 1:
            print(", ", end="")
    print("}," if i < INPUT_SIZE - 1 else "}")
print("};") 