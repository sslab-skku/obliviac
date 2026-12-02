#!/usr/bin/env python3

import random
import sys
import os

input_matrices = None

def generate_matmul_c(input_size, include_output=False):
    global input_matrices
    
    # Format input matrices in chunks of input_size for readability
    matrix_a_chunks = []
    matrix_b_chunks = []
    
    # Split matrices into rows of exactly input_size elements
    for i in range(0, len(input_matrices[0]), input_size):
        chunk_a = input_matrices[0][i:i+input_size]
        chunk_b = input_matrices[1][i:i+input_size]
        matrix_a_chunks.append(', '.join(str(x) for x in chunk_a))
        matrix_b_chunks.append(', '.join(str(x) for x in chunk_b))

    # Prepare the output-printing block separately to avoid backslashes in f-string expressions
    if include_output:
        output_block = (
            f'// Write output to file\n'
            f'    FILE* fp = fopen("matmul_{input_size}_output.txt", "w");\n'
            f'    if (fp != NULL) {{\n'
            f'        unsigned char* p = (unsigned char*)out;\n'
            f'        for(int i=0; i<INPUT_SIZE * INPUT_SIZE * (int)sizeof(int); i++) {{\n'
            f'            fprintf(fp, "%02x", p[i]);\n'
            f'        }}\n'
            f'        fputc(\'\\n\', fp);\n'
            f'        fclose(fp);\n'
            f'    }}'
        )
    else:
        output_block = '// write(1, out, INPUT_SIZE*INPUT_SIZE*4);'

    # Generate the C file content
    c_content = (
        '#include "../../common.h"\n\n'
        '#include <stdint.h>\n'
        '#ifdef __NO_WASM__\n#include <unistd.h>\n#endif\n'
        + ('#include <stdio.h>\n' if include_output else '') + '\n'
        f'#define INPUT_SIZE {input_size}\n\n'
        'void matmul(int n, int in1[][INPUT_SIZE], int in2[][INPUT_SIZE], int out[][INPUT_SIZE]) {\n'
        '    int i, j, k;\n'
        '    for (i = 0; i < n; i++) {\n'
        '        for (j = 0; j < n; j++) {\n'
        '            out[i][j] = 0;\n'
        '            for (k = 0; k < n; k++) {\n'
        '                out[i][j] += in1[i][k] * in2[k][j];\n'
        '            }\n'
        '        }\n'
        '    }\n'
        '}\n\n'
        'extern int in1[INPUT_SIZE][INPUT_SIZE] = {\n'
        + ',\n'.join('    {' + chunk + '}' for chunk in matrix_a_chunks) + '\n};\n\n'
        'extern int in2[INPUT_SIZE][INPUT_SIZE] = {\n'
        + ',\n'.join('    {' + chunk + '}' for chunk in matrix_b_chunks) + '\n};\n\n'
        'extern int out[INPUT_SIZE][INPUT_SIZE] = {0};\n\n'
        '// Driver program to test above function\n'
        + ('int main()' if include_output else 'int entry(int repeat)') + ' \n{ \n'
        '    // for (int i = 0; i < INPUT_SIZE; i++) {\n'
        '    //   for (int j = 0; j < INPUT_SIZE; j++) {\n'
        '    //     read(0, &in1[i][j], 2);\n'
        '    //     read(0, &in2[i][j], 2);\n'
        '    //   }\n'
        '    // }\n'
        + ('    matmul(INPUT_SIZE, in1, in2, out);\n' if include_output else '    for(int i=0; i<repeat; i++){\n        matmul(INPUT_SIZE, in1, in2, out);     \n    }\n')
        + f'    {output_block}\n'
        + ('    return 0;' if include_output else '    return RETURN_MAGIC;') + '\n}'
    )
    return c_content

def main():
    if len(sys.argv) < 2:
        print("Usage: python generate_matmul.py <input_size1> [<input_size2> ...]")
        print("Example: python generate_matmul.py 1000 2000 4000 8000")
        sys.exit(1)
    
    # Create output directories if they don't exist
    basic_dir = "src"
    output_dir = "testcase"
    os.makedirs(output_dir, exist_ok=True)
    
    # Process each input size
    for input_size_str in sys.argv[1:]:
        try:
            input_size = int(input_size_str)
            if input_size <= 0:
                print(f"Error: Input size {input_size} must be positive")
                continue
        except ValueError as e:
            print(f"Error: Invalid input size '{input_size_str}'")
            continue
        
        # Generate random numbers for input matrices
        global input_matrices
        matrix_size = input_size * input_size
        input_matrices = [
            [random.randint(0, 65535) for _ in range(matrix_size)],  # Matrix A
            [random.randint(0, 65535) for _ in range(matrix_size)]   # Matrix B
        ]
        
        # Generate and save basic version
        basic_content = generate_matmul_c(input_size, include_output=False)
        basic_path = os.path.join(basic_dir, f"matmul_{input_size}.c")
        with open(basic_path, 'w') as f:
            f.write(basic_content)
        print(f"Generated basic matmul.c with INPUT_SIZE={input_size}")
        print(f"File saved to: {basic_path}")
        
        # Generate and save output-printing version
        output_content = generate_matmul_c(input_size, include_output=True)
        output_path = os.path.join(output_dir, f"matmul_{input_size}.c")
        with open(output_path, 'w') as f:
            f.write(output_content)
        print(f"Generated output-printing matmul.c with INPUT_SIZE={input_size}")
        print(f"File saved to: {output_path}")

if __name__ == "__main__":
    main() 