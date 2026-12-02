# Good References

- Rust based Tiny Stack Machine: https://github.com/mkhan45/tinyvm/blob/main/src/main.rs

## Stack Machine With Oblivious State

- TODO: Find the paper (22~24, S&P? CCS?) that define Oblivious ISA with decoy predicate

## Stack Machine -> x86 (Register Machine)

```
push 1  => push 1
push 2  => push 2
push 3  => push 3
add     => pop r1; pop r2; add r0, r1, r2; push r0;
add     => pop r1; pop r2; add r0, r1, r2; push r0;
```

With Optimization:

```
push 1  => push 1
push 2  => push 2
push 3  => push 3
add     => pop r1; pop r2; add r0, r1, r2; push r0;
```

## LVOM using Stack Machine

Read opcode(=vADD|vMUL|vPUSH), and the run it Obliviously

```
// Setup Stack
InitialStack : [ opcode | op1 | op2 | ip | ]

Return Stack : [ opcode | op1 | op2 | ip | ]

// Run  OpCode
add




```



## Optimization

```
push 10
push 20
pop
pop
```


