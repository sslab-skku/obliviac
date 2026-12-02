#!/usr/bin/env python3

import random
import sys
import os

input_numbers = None

def generate_histogram_c(input_size, include_output=False):
    global input_numbers
    
    # Format input numbers in chunks of 20 for readability
    input_chunks = []
    for i in range(0, len(input_numbers), 20):
        chunk = input_numbers[i:i+20]
        input_chunks.append(', '.join(str(x) for x in chunk))

    # Prepare the output-printing block separately to avoid backslashes in f-string expressions
    if include_output:
        output_block = (
            f'// Write output to file\n'
            f'    FILE* fp = fopen("histogram_{input_size}_output.txt", "w");\n'
            f'    if (fp != NULL) {{\n'
            f'        unsigned char* p = (unsigned char*)out;\n'
            f'        for(int i=0; i<INPUT_SIZE * (int)sizeof(int); i++) {{\n'
            f'            fprintf(fp, "%02x", p[i]);\n'
            f'        }}\n'
            f'        fputc(\'\\n\', fp);\n'
            f'        fclose(fp);\n'
            f'    }}'
        )
    else:
        output_block = '// write(1, out, INPUT_SIZE*4);'

    # Generate the C file content
    c_content = (
        '#include "../../common.h"\n\n'
        '#include <stdint.h>\n'
        '#ifdef __NO_WASM__\n#include <unistd.h>\n#endif\n'
        + ('#include <stdio.h>\n' if include_output else '') + '\n'
        f'#define INPUT_SIZE {input_size}\n\n'
        'void histogram(int a[], int c[]) {\n'
        '    int i;\n'
        '    int t, v;\n'
        '    for(i=0;i<INPUT_SIZE;i++)\n        c[i]=0;\n'
        '    i=0;\n'
        '    for(i=0;i<INPUT_SIZE;i++) {\n'
        '        v=a[i];\n'
        '        if(v>0) t=v%INPUT_SIZE;\n'
        '        else t=(0-v)%INPUT_SIZE;\n'
        '        c[t]=c[t]+1; \n'
        '    } \n'
        '}\n\n'
        'extern int in[INPUT_SIZE] = {\n'
        + ', '.join(input_chunks) + '\n}; \n'
        'extern int out[INPUT_SIZE] = {0}; \n\n'
        '// Driver program to test above function\n'
        + ('int main()' if include_output else 'int entry(int repeat)') + ' \n{ \n'
        '    // for (int i = 0; i < INPUT_SIZE; i++) {\n'
        '    //   read(0, &in[i], 2);\n'
        '    // }\n'
        + ('    histogram(in, out);\n' if include_output else '    for(int i=0; i<repeat; i++){\n        histogram(in, out);     \n    }\n')
        + f'    {output_block}\n'
        + ('    return 0;' if include_output else '    return RETURN_MAGIC;') + '\n}'
    )
    return c_content

def main():
    if len(sys.argv) < 2:
        print("Usage: python generate_histogram.py <input_size1> [<input_size2> ...]")
        print("Example: python generate_histogram.py 1000 2000 4000 8000")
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
        
        # Generate random numbers for input array
        global input_numbers
        input_numbers = [random.randint(0, 65535) for _ in range(input_size)]
        
        # Generate and save basic version
        basic_content = generate_histogram_c(input_size, include_output=False)
        basic_path = os.path.join(basic_dir, f"histogram_{input_size}.c")
        with open(basic_path, 'w') as f:
            f.write(basic_content)
        print(f"Generated basic histogram.c with INPUT_SIZE={input_size}")
        print(f"File saved to: {basic_path}")
        
        # Generate and save output-printing version
        output_content = generate_histogram_c(input_size, include_output=True)
        output_path = os.path.join(output_dir, f"histogram_{input_size}.c")
        with open(output_path, 'w') as f:
            f.write(output_content)
        print(f"Generated output-printing histogram.c with INPUT_SIZE={input_size}")
        print(f"File saved to: {output_path}")

if __name__ == "__main__":
    main() 