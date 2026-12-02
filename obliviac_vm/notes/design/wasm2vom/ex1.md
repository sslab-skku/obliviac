# Wasm2Obv Examples

## Example 1

### Wasm

```wasm
(func $add_u32 (param $a i32) (param $b i32) (result i32)
    local.get $a
    local.get $b
i32.add)

(func $main (result i32) 
    i32.const 10
    i32.const 20
    call $add_u32
)
```

#### `func $main`

```mips
; (func $main (result i32)

const .RET    ; [.RET]
const 10      ; [10, .RET]
const 20      ; [20, 10, .RET]
call .add_u32 ; [20, 10, .RET] -> [30, .RET]
.RET         ; [30]

```

#### `func $add_u32`

```mips

; (func $add_u32 (param $a i32) (param $b i32) (result i32)
.add_u32:

; Prologue
; bp' = bp + 2
const 2    ; [2]
get %bp    ; [bp, 2]
add        ; [bp + 2]
set %bp    ; []  bp' = bp + 2

; local.get $a
get %bp    ; [bp]
load -1    ; [$a]

; local.get $b
get %bp    ; [bp, $a]
load 0     ; [$b, $a]

; i32.add
add        ; [$a+$b]

; Epilogue
const 2    ; [2, $a+$b]
get %bp    ; [bp, 2, $a+$b]
sub        ; [bp - 2, $a+$b]
set %bp    ; [$a+$b]  bp = bp' - 2

ret        ; [$a+$b]

```

#### `main`

```txt

