!CODE:
@bubblesort:
seek_sp 5
; Parameter layout:
;   $-2: Base address of array
;   $-1: Length of array
; Set effective length L into local $2
local_set $2 $-1

.outer_loop:
  ; if L < 2 then exit outer loop
  lt_u $2 2
  jif .outer_end

  ; set inner loop index j = 0 in local $0
  local_set $0 0

.inner_loop:
  ; Compute (L - 1) and store into $3:
  local_get $2
  const -1
  add
  local_set $3

  ; if j >= (L - 1) then break inner loop
  ge_u $0 $3
  jif .inner_loop_end

  ; --- Load arr[j] into local $1 ---
  local_get $0
  shl 2
  add $-2
  load32
  local_set $1

  ; --- Load arr[j+1] into local $4 ---
  local_get $0
  add 1
  shl 2
  add $-2
  load32
  local_set $4

  ; If arr[j+1] < arr[j] then swap them
  lt_u $4 $1
  jif .do_swap
  jmp .after_swap_check

.do_swap:
  ; Swap: store arr[j+1] (in $4) into arr[j]
  local_get $0
  shl 2
  add $-2
  store32 $4

  ; Swap: store arr[j] (in $1) into arr[j+1]
  local_get $0
  add 1
  shl 2
  add $-2
  store32 $1

.after_swap_check:
  ; Increment j: j = j + 1
;   local_get $0
;   const 1
  add $0 1
  local_set $0
  jmp .inner_loop

.inner_loop_end:
  ; Decrement L: L = L - 1
;   local_get $2
;   const -1
  add $2 -1
  local_set $2
  jmp .outer_loop

.outer_end:
  seek_sp -7
  ret

@entry:
  const @g_arr_u32
  load32 @g_arr_len
  call @bubblesort
  exit

!DATA:
@g_arr_len:
u32= {{arr_len}}

@g_arr_u32:
u32[{{arr_len}}]= {{arr_u32}}