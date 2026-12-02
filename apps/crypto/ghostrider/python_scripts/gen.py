import random
import numpy as np

def generate_random_array(size, target=2568):
    if size < 1:
        raise ValueError("Size must be at least 1")

    array = np.random.randint(low=-2**31, high=2**31, size=size, dtype=np.int32)
    array[array == target] = random.randint(-2**31, 2**31 - 1)
    insert_idx = random.randint(0, size - 1)
    array[insert_idx] = target

    return array

def print_as_single_line_c_array(array, var_name="data"):
    values = ', '.join(str(x) for x in array)
    print(f"int32_t {var_name}[{len(array)}] = {{ {values} }};")

if __name__ == "__main__":
    size = int(input("Enter array size: "))
    array = generate_random_array(size)
    array.sort()
    print_as_single_line_c_array(array)