# VOM Assembly Format


VOM Assembly Text Format is a simple assembly language for the VOM architecture.
- Each line of the assembly text is a single instruction or a label definition.
- Label itself do anything, it is an alias to the current address, but instructions can use the label to refer to the address.
  - Not only for code, but also for data.

**Implementations**
- Instruction Specs: [src/oarch/opcode.rs](../src/oarch/opcode.rs)
- Assembler: [src/oarch/assembler.rs](../src/oarch/assembler.rs)

**Note:**
- Each line should be a single instruction or a label definition.
- Our assembler is not smart enough to handle whitespaces
  - For example, `u32= 0x1234` is VALID.
  - But `u32=0x1234` or `u32 = 0x1234` is INVALID. 

## Syntax

### Basic syntax

VOM Assembly itself is extremely simple, it is just a list of instructions.

```txt
<op> <imm>*

op := add | ...
    | jmp | ...
    | load 
    | ...

    // Data keywords
    | <dtype>= <imm>
    | <dtype>[]= <imm>* ...
    | <dtype>[N]= <imm>* ...

dtype := hex 
       | u32 | u16 | u8 
       | s32 | s16 | s8
```


For example, suppose we have a simple program that
- have 
  - a simple inc subroutine at `0xA0`
  - u32 data `0x1234` at `0xB0`
- and the main routine at `0x00` that
  - loads `0x1234` at `0xB0`
  - jump to the inc subroutine
  - exit

The code would be,
```x86asm
const 0xB0
load
const 0xA0
jmp
...
add
exit
...
bytes= 34 12 00 00
```

With some comments and address,

```x86asm
; Main program
0x00: const 0xB0 ; *0xB0 == 0x1234
0x05: load
0x06: const 0xA0 ; 0xA0 => inc subroutine
0x0B: jmp
...

; Inc subroutine
0xA0: add
0xA1: exit
...

; Data
0xB0: 
bytes= 34 12 00 00 ; VOM uses little-endian format following x86
```


**Conclusion.** 
- Understanding the basic syntax is important to understand how VOM Assembly Text works.
  - Basic syntax shows one-to-one mapping to the VOM binary which would be executed.
    - Theoretically, it is possible to write a program with the basic syntax.
- VOM Did not understand .. 
  - What is global variable
    - It just load the data from the address which may be a global variable.
  - What is function
  - What is code or what is data


### Extended syntax:  Label

However, manually handle the label and calculate the address is error-prone, complicate fornt-end development. 

So VOM Assembly Text provides minimal extension to the assembly language:
- Label
- Comment

```plain
<line> := <asm>
        | <asm> ; COMMENT

<asm> := <label>:
        | <op> <imm>*
```

For example,
```x86asm
@func_label:         => <label>:
    const 1 ; Hey    => <op> <imm> ; COMMENT
    const 2          => <op> <imm>
    add              => <op>
```

Now above basic syntax only code can be written in more convenient way as following:
```x86asm
@main:
  const @g0
  load
  const @inc_fn
  jmp
...
@inc_fn:
  add
  exit
...
@g0:
bytes= 34 12 00 00
```
- Assembler will convert all labels (`@main, @inc_fn, @g0`) into address.
  - It calculates the address of the label automatically.



### Case sensitivity

VOM OpCode is **case-INsensitive**, so following is valid.
```x86asm
@func_label:
  CONST 1
  CONST 2
  ADD
```

However, label is **case-SENSITIVE**, so following two functions are different. 
```x86asm
;; Recommended -> Lower-case
@add_u32:
    CONST 1
    CONST 2
    ADD

;; Not recommended
@ADD_U32:
    const 1
    const 2
    add
```

## Label 

- **Duplicate label is not allowed.**
  - Except the local label

### Naming convention

- `@func:` Function Label
- `'local_label:` 
  - This is a *special* label
  - Quote (`'`) will be replaced into `@func`
      - e.g. `'exit` -> `@func'exit`



## Data keywords (`bytes=, u32=,u16=, ...`)

Those `bytes=, u32=,u16=, ...` commands ACT like an opcode which just set initial value to the memory.

I always forget how little-endian format works, and global variable, data format is a little bit confusing.
So I made a quiz for me to remember.

**Quiz:** 
Suppose we have following data,
```x86asm
@g0:
bytes= 34 12 00 00

@g1:
u32= 0x3412

@g2:
u8= 0x34

@g3:
u8= 0x12
u8= 0x00
u8= 0x00
```

- Q1: The value of `@g2` is `0x34` 
  - No, `@g2` is just a pointer to the memory.
- Q2: `@g2` refers to `0x34`
  - No, it MIGHT refers to `0x34` depends on the load instruction.
- Q3: The result of `load_u32` of `@g0` and `@g2` are equivalent.
  - Yes, `@g2:` just labels the starting point of the memory. 
- Q4.a: The result of `load_u32` of `@g0` and `@g1` are equivalent.
  - **NO**
- Q4.b: What's the result of `const @g1; and 0b11`?
  - `0x12`, VOM uses little-endian format.


## Extended syntax: Pseudo immediate

### Pseudo Constant Imm
Following two codes are equivalent,
```x86asm
DIV 12 3
call @hello_fn
```

```x86asm
const 12
const 3
DIV
const @hello_fn
call
```

### Pseudo Local Imm
Following two codes are equivalent,
```x86asm
DIV $-1 $2
add $2
local_set $1
```

```x86asm
local_get -1
local_get 2
DIV
local_get 2
ADD
local_set 1
```

## Call Frame

```
arg0 arg1 arg2 | local0 local1 ... 3
-3    -2    -1 | 0      1          0xa
               | BP                SP
```

```x86asm
```

## Example

### FindMax

```x86asm
!CODE:
; (arr, len) -> max
@findmax:
    ; local[3]= l0 $l_max $l_tmp
    seek_sp 3
    local_set $0 0   ; i
    local_set $1 0   ; max
    local_set $2 0   ; tmp

    .loop:
        ; break if i >= len
        ge_u $0 $-1
        jif .loop_end

        ; tmp = *(arr + i*4)
        shl $0 2
        add $-2
        load32
        local_set $2

        ; = tmp < max ?
        lt_u $2 $1 ;; tmp < max

        jif .lt_max

        local_set $1 $2

        .lt_max:

        ; i++
        add $0 1
        local_set $0

        jmp .loop

    .loop_end:

    local_set $-2 $1

    seek_sp -4 ; +3 locals +2 params, -1 return
    ret

@entry:
    const @g_arr_u32
    load32 @g_arr_len
    call @findmax
    exit


!DATA:
@g_arr_len:
u32= 5

@g_arr_u32:
u32[1000]= 1 2 5 4 1
```
