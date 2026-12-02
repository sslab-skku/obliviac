# ALU

## AVX based multiplexer
### Add, Sub, And, Xor

```x86asm

mov %t, %src1
add %t, %src2
pinsrd xmm1, %t, 0

mov %t, %src1
sub %t, %src2
pinsrd xmm1, %t, 1

mov %t, %src1
and %t, %src2
pinsrd xmm1, %t, 2

mov %t, %src1
xor %t, %src2
pinsrd xmm1, %t, 3

vmovd xmm0, %op_type
vpermd xmm0, xmm0, xmm1
vmovd %result, xmm0



--- VS ---

mov %t, %src1
add %t, %src2
cmp %op_type, ADD
cmove %result, %t

mov %t, %src1
sub %t, %src2
cmp %op_type, SUB
cmove %result, %t

mov %t, %src1
and %t, %src2
cmp %op_type, AND
cmove %result, %t

mov %t, %src1
xor %t, %src2
cmp %op_type, XOR
cmove %result, %t




```

Extended
```x86asm

;; ADD
mov %t, %src1 
add %t, %src2
pinsrd xmm1, %t, 0

;; SUB
mov %t, %src1
sub %t, %src2
pinsrd xmm1, %t, 1

;; AND
mov %t, %src1
and %t, %src2
pinsrd xmm1, %t, 2

;; XOR
mov %t, %src1
xor %t, %src2
pinsrd xmm1, %t, 3

; Shift Left (Variadic)
mov %t, %src1 
shlx %t, %src2
pinsrd xmm2, %t, 0

; Rotate Left (Variadic)
mov %t, %src1
mov cl, %src2
rcl %t, cl
pinsrd xmm2, %t, 1

mov %t, %src1
and %t, %src2
pinsrd xmm2, %t, 2

mov %t, %src1
xor %t, %src2
pinsrd xmm2, %t, 3

vmovd xmm0, %OP_TYPE
vpermi2d xmm0, xmm1, xmm2
vmovd %result, xmm0
```

### Compare Instructions

```x86asm
cmp %src1, %src2
sete %t
pinsrb
setne %t
setge %t
setgt %t
setle %t
setlt %t
...
```



## Basic 
### ADD (=Sub, Cmp)

```x86asm

; A: do add?
; N: neg src2?

    | A | N |
----|---|---|----
add | 1 | 0 | ..
sub | 1 | 1 | ..

%r_N = %OP[N] ; 0 or 1 ->  Should negate src2?

;; Conditional Negation
mov %t0, %src2
neg %t0
bt %op, N  // ALU..?
cmovc %src2, %t0

;; Addition
mov %dst, %src1
add %dst, %src2 // ALU cycle

;; ---- VS -----

cmp %op, ADD     // ALU cycle
mov %tmp, %src1 
add %tmp, %src2  // ALU cycle
cmove %dst, %tmp

cmp %op, SUB // ALU cycle
mov %tmp, %src1
sub %tmp, %src2  // ALU cycle
cmove %dst, %tmp


```

## XOR, NOT, AND, OR

```x86asm   
```

## NOT ([i32] -> [i32])

```x86asm
;; %DO_NOT_OP = 1 or 0

--- Version 1 ---
xor %t, %t
bt %op, NOT_OP_BIT
setc %t
neg %t ; 0xff.ff or 0x00.00
xor %src1, %t

--- Version 2 ---
and %op, N
sal %t, (31-N)
sar %t, 31
xor %src1, %t

```





## Compare Instructions

Compare Instruction opcodes are defined considering the efficiency.

```x86asm

        |-7-|-6-|-543-|-210-|
        | T | F | CSZ | CSZ |
|-------|---|---|-----|-----|
| eq    | 1 | 0 | 0-1 | 1_1 |
| gt_u  | 1 | 0 | 0-0 | 1_1 |
| lt_u  | 1 | 0 | 1-0 | 1_1 |
| gt_s  | 1 | 0 | -00 | _11 |
| lt_s  | 1 | 0 | -10 | _11 |
|       |   |   |     |     |
| ne    | 1 | 1 | 0-1 | 1_1 |
| le_u  | 1 | 1 | 0-0 | 1_1 |
| ge_u  | 1 | 1 | 1-0 | 1_1 |
| le_s  | 1 | 1 | -00 | _11 |
| ge_s  | 1 | 1 | -10 | _11 |
```


Supposed that we have Result CZS `%R_CZS`

```x86asm

; decode %opcode
->> %OP_CZS, %OP_MSK, %OP_T, %OP_F

xor %OP_CZS, %R_CZS  ; e.g. 100 ^ 101  = 001
not %OP_CZS          ;                -> 110
xor %OP_CZS, %OP_MSK ; e.g. 011 ^ 110  = 101



cmp %src1, %src2 
... 
->> %R_CZS (Result CZS)


```


## Jump Instructions

There are only 2 Jump Instruction!
All jge,jgt ... are decided by Compare instructions.

          76543210
|-------|----------|
| br    | TBD      |
| br_if | TBD      |


## 


