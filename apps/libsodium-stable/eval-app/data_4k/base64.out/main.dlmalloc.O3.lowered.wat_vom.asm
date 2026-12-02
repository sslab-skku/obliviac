!CODE:
@select:
    ; select(condition, first, second) -> result
    ; if condition is non-zero, return first, otherwise return second
    LOCAL_GET $-1  ; condition

    JZ .select_false
        LOCAL_GET $-3  ;
        JMP .select_end
    .select_false:
        LOCAL_GET $-2  ;
    .select_end:
    LOCAL_SET $-3
    ; SEEK_SP -2  ;
    RET


@indirect_call_wrapper:                                                                                                                                                                ; stack_depth = 0
    .call_block_0_start:                                                                                                                                                               ; stack_depth = 0
        LOCAL_GET -1                                                                                                                                                                   ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JIF .call_block_0_end                                                                                                                                                          ; stack_depth = 0
        EXIT ; No Matching Call Index in Table                                                                                                                                         ; stack_depth = 0
    .call_block_0_end:                                                                                                                                                                 ; stack_depth = 0
    SEEK_SP -1                                                                                                                                                                        ; stack_depth = -1
    EXIT ; No Matching Call Index in Table                                                                                                                                            ; stack_depth = -1
                                                                                                                                                                                      ; stack_depth = -1
                                                                                                                                                                                      ; stack_depth = -1
@func_0:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 272                                                                                                                                                                          ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 12                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                     ; stack_depth = 1
        CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 1, table_index: 0 }                                                                                     ; stack_depth = 1
        SEEK_SP -1 ; Adjust stack after call (args: 0, rets: 0)                                                                                                                        ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    EXIT ; Unreachable                                                                                                                                                                 ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_1:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST -7                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 1                                                                                                                                                                            ; stack_depth = 2
    NE                                                                                                                                                                                 ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CALL @func_0                                                                                                                                                                   ; stack_depth = 0
        EXIT ; Unreachable                                                                                                                                                             ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_2:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 63                                                                                                                                                                           ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    CONST 255                                                                                                                                                                          ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 255                                                                                                                                                                          ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    CONST 95                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 12                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 3
    CONST 62                                                                                                                                                                           ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 255                                                                                                                                                                          ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 255                                                                                                                                                                          ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    CONST 45                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 12                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 3
    CONST 26                                                                                                                                                                           ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    CONST 255                                                                                                                                                                          ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 12                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 4
    CONST 65                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 12                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 4
    CONST 71                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST 255                                                                                                                                                                          ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    CONST 12                                                                                                                                                                           ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 6
    CONST 52                                                                                                                                                                           ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 8                                                                                                                                                                            ; stack_depth = 7
    SHR_U                                                                                                                                                                              ; stack_depth = 6
    CONST 255                                                                                                                                                                          ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 12                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 4
    CONST 4                                                                                                                                                                            ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    CONST 12                                                                                                                                                                           ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 5
    CONST 62                                                                                                                                                                           ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 8                                                                                                                                                                            ; stack_depth = 6
    SHR_U                                                                                                                                                                              ; stack_depth = 5
    CONST 255                                                                                                                                                                          ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    CONST 255                                                                                                                                                                          ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_3:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 63                                                                                                                                                                           ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    CONST 255                                                                                                                                                                          ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 255                                                                                                                                                                          ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    CONST 47                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 12                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 3
    CONST 62                                                                                                                                                                           ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 255                                                                                                                                                                          ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 255                                                                                                                                                                          ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    CONST 43                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 12                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 3
    CONST 26                                                                                                                                                                           ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    CONST 255                                                                                                                                                                          ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 12                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 4
    CONST 65                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 12                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 4
    CONST 71                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST 255                                                                                                                                                                          ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    CONST 12                                                                                                                                                                           ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 6
    CONST 52                                                                                                                                                                           ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 8                                                                                                                                                                            ; stack_depth = 7
    SHR_U                                                                                                                                                                              ; stack_depth = 6
    CONST 255                                                                                                                                                                          ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 12                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 4
    CONST 4                                                                                                                                                                            ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    CONST 12                                                                                                                                                                           ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 5
    CONST 62                                                                                                                                                                           ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 8                                                                                                                                                                            ; stack_depth = 6
    SHR_U                                                                                                                                                                              ; stack_depth = 5
    CONST 255                                                                                                                                                                          ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    CONST 255                                                                                                                                                                          ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@entry:
    CONST 0 ; 0/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/10 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/10 local                                                                                                                                                               ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 80                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $9 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $9 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    CONST 1234567789                                                                                                                                                                   ; stack_depth = 1
    LOCAL_SET $5                                                                                                                                                                       ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LE_S                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST -64                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            CONST 48                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 56 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 52 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 48 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 44 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 40 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 36 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 40                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 1
            CALL @func_1                                                                                                                                                               ; stack_depth = 1
            SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 44                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 2
            CONST 3                                                                                                                                                                    ; stack_depth = 3
            DIV                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 44                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 3
            CONST 3                                                                                                                                                                    ; stack_depth = 4
            MUL                                                                                                                                                                        ; stack_depth = 3
            SUB                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 20                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 32 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 1
            JZ .if_0_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                .block_1_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 40                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    EQ                                                                                                                                                                 ; stack_depth = 1
                    JZ .if_1_else ; label = @5                                                                                                                                         ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 32                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                     ; stack_depth = 2
                        CONST 4                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 32 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                    ; stack_depth = 0
                        JMP .block_1_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                    .if_1_else: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    .if_1_end: ; label = @4 entry depth = 0                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 32                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                         ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 16                                                                                                                                                           ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                         ; stack_depth = 3
                    CONST 1                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 2                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 32 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                        ; stack_depth = 0
                .block_1_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
            .if_0_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_0_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 52                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 32                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 2
            LE_U                                                                                                                                                                       ; stack_depth = 1
            JZ .if_2_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                CALL @func_0                                                                                                                                                           ; stack_depth = 0
                EXIT ; Unreachable                                                                                                                                                     ; stack_depth = 0
            .if_2_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_2_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            .block_2_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 40                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 4                                                                                                                                                                ; stack_depth = 2
                AND                                                                                                                                                                    ; stack_depth = 1
                JZ .if_3_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    .loop_1_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 24                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 44                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                     ; stack_depth = 2
                        LT_U                                                                                                                                                           ; stack_depth = 1
                        JZ .if_4_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 12                                                                                                                                                   ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 1
                            CONST 8                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 48                                                                                                                                                   ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                 ; stack_depth = 1
                            LOCAL_SET $2                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 24                                                                                                                                                   ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                 ; stack_depth = 2
                            LOCAL_TEE $3                                                                                                                                               ; stack_depth = 2
                            CONST 1                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 24 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 2
                            LOCAL_GET $3                                                                                                                                               ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                   ; stack_depth = 2
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 12 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 36                                                                                                                                                   ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                 ; stack_depth = 2
                            CONST 8                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 36 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                ; stack_depth = 0
                            .loop_2_start: ; label = @7                                                                                                                                ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 36                                                                                                                                               ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                             ; stack_depth = 1
                                CONST 6                                                                                                                                                ; stack_depth = 2
                                GE_U                                                                                                                                                   ; stack_depth = 1
                                JZ .if_5_else ; label = @8                                                                                                                             ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    CONST 36                                                                                                                                           ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                         ; stack_depth = 2
                                    CONST 6                                                                                                                                            ; stack_depth = 3
                                    SUB                                                                                                                                                ; stack_depth = 2
                                    LOCAL_SET $9 ; Pop value into temp local                                                                                                           ; stack_depth = 1
                                    CONST 36 ; Push offset                                                                                                                             ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $9 ; Restore Value                                                                                                                       ; stack_depth = 2
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                        ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    CONST 12                                                                                                                                           ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                         ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    CONST 36                                                                                                                                           ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                         ; stack_depth = 2
                                    SHR_U                                                                                                                                              ; stack_depth = 1
                                    CONST 63                                                                                                                                           ; stack_depth = 2
                                    AND                                                                                                                                                ; stack_depth = 1
                                    CALL @func_2                                                                                                                                       ; stack_depth = 1
                                    LOCAL_SET $1                                                                                                                                       ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    CONST 56                                                                                                                                           ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                         ; stack_depth = 1
                                    LOCAL_SET $2                                                                                                                                       ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    CONST 28                                                                                                                                           ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                         ; stack_depth = 2
                                    LOCAL_TEE $3                                                                                                                                       ; stack_depth = 2
                                    CONST 1                                                                                                                                            ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOCAL_SET $9 ; Pop value into temp local                                                                                                           ; stack_depth = 1
                                    CONST 28 ; Push offset                                                                                                                             ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $9 ; Restore Value                                                                                                                       ; stack_depth = 2
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                        ; stack_depth = 0
                                    LOCAL_GET $2                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $3                                                                                                                                       ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 2
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                          ; stack_depth = 0
                                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                             ; stack_depth = 0
                                .if_5_else: ; label = @7 entry depth = 0                                                                                                               ; stack_depth = 0
                                .if_5_end: ; label = @7 entry depth = 0                                                                                                                ; stack_depth = 0
                            .loop_2_end: ; label = @6 entry depth = 0                                                                                                                  ; stack_depth = 0
                            JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_4_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        .if_4_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                    .loop_1_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 36                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                         ; stack_depth = 1
                    JZ .if_6_else ; label = @5                                                                                                                                         ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 12                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 1
                        CONST 6                                                                                                                                                        ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 36                                                                                                                                                       ; stack_depth = 4
                        ADD                                                                                                                                                            ; stack_depth = 3
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                     ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        CONST 63                                                                                                                                                       ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CALL @func_2                                                                                                                                                   ; stack_depth = 1
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 56                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 28                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_TEE $3                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 28 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $3                                                                                                                                                   ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                      ; stack_depth = 0
                    .if_6_else: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    .if_6_end: ; label = @4 entry depth = 0                                                                                                                            ; stack_depth = 0
                    JMP .block_2_end ; relative depth = 1 entry depth = 0                                                                                                              ; stack_depth = 0
                .if_3_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_3_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
                .loop_3_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 24                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 44                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                         ; stack_depth = 2
                    LT_U                                                                                                                                                               ; stack_depth = 1
                    JZ .if_7_else ; label = @5                                                                                                                                         ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 12                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 1
                        CONST 8                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 48                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 24                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_TEE $3                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 24 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $3                                                                                                                                                   ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                       ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 12 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 36                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                     ; stack_depth = 2
                        CONST 8                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 36 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                    ; stack_depth = 0
                        .loop_4_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 36                                                                                                                                                   ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                 ; stack_depth = 1
                            CONST 6                                                                                                                                                    ; stack_depth = 2
                            GE_U                                                                                                                                                       ; stack_depth = 1
                            JZ .if_8_else ; label = @7                                                                                                                                 ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                CONST 36                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                             ; stack_depth = 2
                                CONST 6                                                                                                                                                ; stack_depth = 3
                                SUB                                                                                                                                                    ; stack_depth = 2
                                LOCAL_SET $9 ; Pop value into temp local                                                                                                               ; stack_depth = 1
                                CONST 36 ; Push offset                                                                                                                                 ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_GET $9 ; Restore Value                                                                                                                           ; stack_depth = 2
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                            ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 12                                                                                                                                               ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                             ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                CONST 36                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                             ; stack_depth = 2
                                SHR_U                                                                                                                                                  ; stack_depth = 1
                                CONST 63                                                                                                                                               ; stack_depth = 2
                                AND                                                                                                                                                    ; stack_depth = 1
                                CALL @func_3                                                                                                                                           ; stack_depth = 1
                                LOCAL_SET $1                                                                                                                                           ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 56                                                                                                                                               ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                             ; stack_depth = 1
                                LOCAL_SET $2                                                                                                                                           ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                CONST 28                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                             ; stack_depth = 2
                                LOCAL_TEE $3                                                                                                                                           ; stack_depth = 2
                                CONST 1                                                                                                                                                ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOCAL_SET $9 ; Pop value into temp local                                                                                                               ; stack_depth = 1
                                CONST 28 ; Push offset                                                                                                                                 ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_GET $9 ; Restore Value                                                                                                                           ; stack_depth = 2
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                            ; stack_depth = 0
                                LOCAL_GET $2                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $3                                                                                                                                           ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 2
                                STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                              ; stack_depth = 0
                                JMP .loop_4_start ; relative depth = 1 entry depth = 0                                                                                                 ; stack_depth = 0
                            .if_8_else: ; label = @6 entry depth = 0                                                                                                                   ; stack_depth = 0
                            .if_8_end: ; label = @6 entry depth = 0                                                                                                                    ; stack_depth = 0
                        .loop_4_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        JMP .loop_3_start ; relative depth = 1 entry depth = 0                                                                                                         ; stack_depth = 0
                    .if_7_else: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    .if_7_end: ; label = @4 entry depth = 0                                                                                                                            ; stack_depth = 0
                .loop_3_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 36                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                             ; stack_depth = 1
                JZ .if_9_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 12                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST 6                                                                                                                                                            ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 36                                                                                                                                                           ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                         ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    SHL                                                                                                                                                                ; stack_depth = 1
                    CONST 63                                                                                                                                                           ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    CALL @func_3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 56                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 28                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 2
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 28 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                .if_9_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_9_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .block_2_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 0
            .block_3_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 28                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 32                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                             ; stack_depth = 2
                GT_U                                                                                                                                                                   ; stack_depth = 1
                JZ .if_10_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 60 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                        ; stack_depth = 0
                    JMP .block_3_end ; relative depth = 1 entry depth = 0                                                                                                              ; stack_depth = 0
                .if_10_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_10_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .loop_5_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 28                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 32                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                         ; stack_depth = 2
                    LT_U                                                                                                                                                               ; stack_depth = 1
                    JZ .if_11_else ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 56                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 28                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_TEE $2                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 28 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        CONST 61                                                                                                                                                       ; stack_depth = 2
                        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                      ; stack_depth = 0
                        JMP .loop_5_start ; relative depth = 1 entry depth = 0                                                                                                         ; stack_depth = 0
                    .if_11_else: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    .if_11_end: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                .loop_5_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .loop_6_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 56                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 28                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 2
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 28 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 28                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 52                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                         ; stack_depth = 2
                    LT_U                                                                                                                                                               ; stack_depth = 1
                    JIF .loop_6_start ; relative depth = 0 entry depth = 0                                                                                                             ; stack_depth = 0
                .loop_6_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 56                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                             ; stack_depth = 2
                LOCAL_SET $9 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 60 ; Push offset                                                                                                                                                 ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $9 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                            ; stack_depth = 0
            .block_3_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 60                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST -64                                                                                                                                                                  ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JZ .if_12_else ; label = @3                                                                                                                                                ; stack_depth = 0
                CONST -1                                                                                                                                                               ; stack_depth = 1
                LOCAL_SET $5                                                                                                                                                           ; stack_depth = 0
                JMP .block_0_end ; relative depth = 2 entry depth = 0                                                                                                                  ; stack_depth = 0
            .if_12_else: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            .if_12_end: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST -64                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 60 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 56 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            CONST 48                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 52 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 48 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 44 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            CONST 12                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 40 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 36 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 32 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 1
            CALL @func_1                                                                                                                                                               ; stack_depth = 1
            SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 32                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            .loop_7_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                .block_4_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 24                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 48                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                         ; stack_depth = 2
                    GE_U                                                                                                                                                               ; stack_depth = 1
                    JIF .block_4_end ; relative depth = 0 entry depth = 0                                                                                                              ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 52                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                         ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 3 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                          ; stack_depth = 0
                    .block_5_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 16                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                     ; stack_depth = 1
                        JZ .if_13_else ; label = @6                                                                                                                                    ; stack_depth = 0
                            CONST @global_0                                                                                                                                            ; stack_depth = 1
                            LOAD32 ; global.get 0                                                                                                                                      ; stack_depth = 1
                            CONST 16                                                                                                                                                   ; stack_depth = 2
                            SUB                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 3                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                             ; ** ERROR: memarg.align is not 2 for LOAD8S algin= 0                                                                                                     ; stack_depth = 2
                            LOAD8_S ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                 ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 12 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 3
                            CONST 12                                                                                                                                                   ; stack_depth = 4
                            ADD                                                                                                                                                        ; stack_depth = 3
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 3
                            CONST 95                                                                                                                                                   ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            SUB                                                                                                                                                        ; stack_depth = 2
                            CONST 8                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 255                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 255                                                                                                                                                  ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 0                                                                                                                                                    ; stack_depth = 3
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 4
                            CONST 12                                                                                                                                                   ; stack_depth = 5
                            ADD                                                                                                                                                        ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 4
                            CONST 45                                                                                                                                                   ; stack_depth = 5
                            XOR                                                                                                                                                        ; stack_depth = 4
                            SUB                                                                                                                                                        ; stack_depth = 3
                            CONST 8                                                                                                                                                    ; stack_depth = 4
                            SHR_U                                                                                                                                                      ; stack_depth = 3
                            CONST 255                                                                                                                                                  ; stack_depth = 4
                            AND                                                                                                                                                        ; stack_depth = 3
                            CONST 255                                                                                                                                                  ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            CONST 62                                                                                                                                                   ; stack_depth = 4
                            AND                                                                                                                                                        ; stack_depth = 3
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 4
                            CONST 12                                                                                                                                                   ; stack_depth = 5
                            ADD                                                                                                                                                        ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 4
                            CONST 4                                                                                                                                                    ; stack_depth = 5
                            ADD                                                                                                                                                        ; stack_depth = 4
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 5
                            CONST 12                                                                                                                                                   ; stack_depth = 6
                            ADD                                                                                                                                                        ; stack_depth = 5
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 5
                            CONST 48                                                                                                                                                   ; stack_depth = 6
                            SUB                                                                                                                                                        ; stack_depth = 5
                            CONST 8                                                                                                                                                    ; stack_depth = 6
                            SHR_U                                                                                                                                                      ; stack_depth = 5
                            CONST 255                                                                                                                                                  ; stack_depth = 6
                            AND                                                                                                                                                        ; stack_depth = 5
                            CONST 255                                                                                                                                                  ; stack_depth = 6
                            XOR                                                                                                                                                        ; stack_depth = 5
                            CONST 57                                                                                                                                                   ; stack_depth = 6
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 7
                            CONST 12                                                                                                                                                   ; stack_depth = 8
                            ADD                                                                                                                                                        ; stack_depth = 7
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 7
                            SUB                                                                                                                                                        ; stack_depth = 6
                            CONST 8                                                                                                                                                    ; stack_depth = 7
                            SHR_U                                                                                                                                                      ; stack_depth = 6
                            CONST 255                                                                                                                                                  ; stack_depth = 7
                            AND                                                                                                                                                        ; stack_depth = 6
                            CONST 255                                                                                                                                                  ; stack_depth = 7
                            XOR                                                                                                                                                        ; stack_depth = 6
                            AND                                                                                                                                                        ; stack_depth = 5
                            AND                                                                                                                                                        ; stack_depth = 4
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 5
                            CONST 12                                                                                                                                                   ; stack_depth = 6
                            ADD                                                                                                                                                        ; stack_depth = 5
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 5
                            CONST 65                                                                                                                                                   ; stack_depth = 6
                            SUB                                                                                                                                                        ; stack_depth = 5
                            LOCAL_TEE $2                                                                                                                                               ; stack_depth = 5
                            CONST 8                                                                                                                                                    ; stack_depth = 6
                            SHR_U                                                                                                                                                      ; stack_depth = 5
                            CONST 255                                                                                                                                                  ; stack_depth = 6
                            AND                                                                                                                                                        ; stack_depth = 5
                            CONST 255                                                                                                                                                  ; stack_depth = 6
                            XOR                                                                                                                                                        ; stack_depth = 5
                            CONST 90                                                                                                                                                   ; stack_depth = 6
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 7
                            CONST 12                                                                                                                                                   ; stack_depth = 8
                            ADD                                                                                                                                                        ; stack_depth = 7
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 7
                            SUB                                                                                                                                                        ; stack_depth = 6
                            CONST 8                                                                                                                                                    ; stack_depth = 7
                            SHR_U                                                                                                                                                      ; stack_depth = 6
                            CONST 255                                                                                                                                                  ; stack_depth = 7
                            AND                                                                                                                                                        ; stack_depth = 6
                            CONST 255                                                                                                                                                  ; stack_depth = 7
                            XOR                                                                                                                                                        ; stack_depth = 6
                            AND                                                                                                                                                        ; stack_depth = 5
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 6
                            AND                                                                                                                                                        ; stack_depth = 5
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 6
                            CONST 12                                                                                                                                                   ; stack_depth = 7
                            ADD                                                                                                                                                        ; stack_depth = 6
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 6
                            CONST 71                                                                                                                                                   ; stack_depth = 7
                            SUB                                                                                                                                                        ; stack_depth = 6
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 7
                            CONST 12                                                                                                                                                   ; stack_depth = 8
                            ADD                                                                                                                                                        ; stack_depth = 7
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 7
                            CONST 97                                                                                                                                                   ; stack_depth = 8
                            SUB                                                                                                                                                        ; stack_depth = 7
                            CONST 8                                                                                                                                                    ; stack_depth = 8
                            SHR_U                                                                                                                                                      ; stack_depth = 7
                            CONST 255                                                                                                                                                  ; stack_depth = 8
                            AND                                                                                                                                                        ; stack_depth = 7
                            CONST 255                                                                                                                                                  ; stack_depth = 8
                            XOR                                                                                                                                                        ; stack_depth = 7
                            CONST 122                                                                                                                                                  ; stack_depth = 8
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 9
                            CONST 12                                                                                                                                                  ; stack_depth = 10
                            ADD                                                                                                                                                        ; stack_depth = 9
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 9
                            SUB                                                                                                                                                        ; stack_depth = 8
                            CONST 8                                                                                                                                                    ; stack_depth = 9
                            SHR_U                                                                                                                                                      ; stack_depth = 8
                            CONST 255                                                                                                                                                  ; stack_depth = 9
                            AND                                                                                                                                                        ; stack_depth = 8
                            CONST 255                                                                                                                                                  ; stack_depth = 9
                            XOR                                                                                                                                                        ; stack_depth = 8
                            AND                                                                                                                                                        ; stack_depth = 7
                            AND                                                                                                                                                        ; stack_depth = 6
                            OR                                                                                                                                                         ; stack_depth = 5
                            OR                                                                                                                                                         ; stack_depth = 4
                            OR                                                                                                                                                         ; stack_depth = 3
                            OR                                                                                                                                                         ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 8 ; Push offset                                                                                                                                      ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                 ; stack_depth = 0
                            JMP .block_5_end ; relative depth = 1 entry depth = 0                                                                                                      ; stack_depth = 0
                        .if_13_else: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        .if_13_end: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        CONST @global_0                                                                                                                                                ; stack_depth = 1
                        LOAD32 ; global.get 0                                                                                                                                          ; stack_depth = 1
                        CONST 16                                                                                                                                                       ; stack_depth = 2
                        SUB                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 3                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                         ; ** ERROR: memarg.align is not 2 for LOAD8S algin= 0                                                                                                         ; stack_depth = 2
                        LOAD8_S ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 12 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 3
                        CONST 12                                                                                                                                                       ; stack_depth = 4
                        ADD                                                                                                                                                            ; stack_depth = 3
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 3
                        CONST 47                                                                                                                                                       ; stack_depth = 4
                        XOR                                                                                                                                                            ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        CONST 8                                                                                                                                                        ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        CONST 255                                                                                                                                                      ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        CONST 255                                                                                                                                                      ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        CONST 63                                                                                                                                                       ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        CONST 0                                                                                                                                                        ; stack_depth = 3
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 4
                        CONST 12                                                                                                                                                       ; stack_depth = 5
                        ADD                                                                                                                                                            ; stack_depth = 4
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 4
                        CONST 43                                                                                                                                                       ; stack_depth = 5
                        XOR                                                                                                                                                            ; stack_depth = 4
                        SUB                                                                                                                                                            ; stack_depth = 3
                        CONST 8                                                                                                                                                        ; stack_depth = 4
                        SHR_U                                                                                                                                                          ; stack_depth = 3
                        CONST 255                                                                                                                                                      ; stack_depth = 4
                        AND                                                                                                                                                            ; stack_depth = 3
                        CONST 255                                                                                                                                                      ; stack_depth = 4
                        XOR                                                                                                                                                            ; stack_depth = 3
                        CONST 62                                                                                                                                                       ; stack_depth = 4
                        AND                                                                                                                                                            ; stack_depth = 3
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 4
                        CONST 12                                                                                                                                                       ; stack_depth = 5
                        ADD                                                                                                                                                            ; stack_depth = 4
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 4
                        CONST 4                                                                                                                                                        ; stack_depth = 5
                        ADD                                                                                                                                                            ; stack_depth = 4
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 5
                        CONST 12                                                                                                                                                       ; stack_depth = 6
                        ADD                                                                                                                                                            ; stack_depth = 5
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 5
                        CONST 48                                                                                                                                                       ; stack_depth = 6
                        SUB                                                                                                                                                            ; stack_depth = 5
                        CONST 8                                                                                                                                                        ; stack_depth = 6
                        SHR_U                                                                                                                                                          ; stack_depth = 5
                        CONST 255                                                                                                                                                      ; stack_depth = 6
                        AND                                                                                                                                                            ; stack_depth = 5
                        CONST 255                                                                                                                                                      ; stack_depth = 6
                        XOR                                                                                                                                                            ; stack_depth = 5
                        CONST 57                                                                                                                                                       ; stack_depth = 6
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 7
                        CONST 12                                                                                                                                                       ; stack_depth = 8
                        ADD                                                                                                                                                            ; stack_depth = 7
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 7
                        SUB                                                                                                                                                            ; stack_depth = 6
                        CONST 8                                                                                                                                                        ; stack_depth = 7
                        SHR_U                                                                                                                                                          ; stack_depth = 6
                        CONST 255                                                                                                                                                      ; stack_depth = 7
                        AND                                                                                                                                                            ; stack_depth = 6
                        CONST 255                                                                                                                                                      ; stack_depth = 7
                        XOR                                                                                                                                                            ; stack_depth = 6
                        AND                                                                                                                                                            ; stack_depth = 5
                        AND                                                                                                                                                            ; stack_depth = 4
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 5
                        CONST 12                                                                                                                                                       ; stack_depth = 6
                        ADD                                                                                                                                                            ; stack_depth = 5
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 5
                        CONST 65                                                                                                                                                       ; stack_depth = 6
                        SUB                                                                                                                                                            ; stack_depth = 5
                        LOCAL_TEE $2                                                                                                                                                   ; stack_depth = 5
                        CONST 8                                                                                                                                                        ; stack_depth = 6
                        SHR_U                                                                                                                                                          ; stack_depth = 5
                        CONST 255                                                                                                                                                      ; stack_depth = 6
                        AND                                                                                                                                                            ; stack_depth = 5
                        CONST 255                                                                                                                                                      ; stack_depth = 6
                        XOR                                                                                                                                                            ; stack_depth = 5
                        CONST 90                                                                                                                                                       ; stack_depth = 6
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 7
                        CONST 12                                                                                                                                                       ; stack_depth = 8
                        ADD                                                                                                                                                            ; stack_depth = 7
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 7
                        SUB                                                                                                                                                            ; stack_depth = 6
                        CONST 8                                                                                                                                                        ; stack_depth = 7
                        SHR_U                                                                                                                                                          ; stack_depth = 6
                        CONST 255                                                                                                                                                      ; stack_depth = 7
                        AND                                                                                                                                                            ; stack_depth = 6
                        CONST 255                                                                                                                                                      ; stack_depth = 7
                        XOR                                                                                                                                                            ; stack_depth = 6
                        AND                                                                                                                                                            ; stack_depth = 5
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 6
                        AND                                                                                                                                                            ; stack_depth = 5
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 6
                        CONST 12                                                                                                                                                       ; stack_depth = 7
                        ADD                                                                                                                                                            ; stack_depth = 6
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 6
                        CONST 71                                                                                                                                                       ; stack_depth = 7
                        SUB                                                                                                                                                            ; stack_depth = 6
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 7
                        CONST 12                                                                                                                                                       ; stack_depth = 8
                        ADD                                                                                                                                                            ; stack_depth = 7
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 7
                        CONST 97                                                                                                                                                       ; stack_depth = 8
                        SUB                                                                                                                                                            ; stack_depth = 7
                        CONST 8                                                                                                                                                        ; stack_depth = 8
                        SHR_U                                                                                                                                                          ; stack_depth = 7
                        CONST 255                                                                                                                                                      ; stack_depth = 8
                        AND                                                                                                                                                            ; stack_depth = 7
                        CONST 255                                                                                                                                                      ; stack_depth = 8
                        XOR                                                                                                                                                            ; stack_depth = 7
                        CONST 122                                                                                                                                                      ; stack_depth = 8
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 9
                        CONST 12                                                                                                                                                      ; stack_depth = 10
                        ADD                                                                                                                                                            ; stack_depth = 9
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 9
                        SUB                                                                                                                                                            ; stack_depth = 8
                        CONST 8                                                                                                                                                        ; stack_depth = 9
                        SHR_U                                                                                                                                                          ; stack_depth = 8
                        CONST 255                                                                                                                                                      ; stack_depth = 9
                        AND                                                                                                                                                            ; stack_depth = 8
                        CONST 255                                                                                                                                                      ; stack_depth = 9
                        XOR                                                                                                                                                            ; stack_depth = 8
                        AND                                                                                                                                                            ; stack_depth = 7
                        AND                                                                                                                                                            ; stack_depth = 6
                        OR                                                                                                                                                             ; stack_depth = 5
                        OR                                                                                                                                                             ; stack_depth = 4
                        OR                                                                                                                                                             ; stack_depth = 3
                        OR                                                                                                                                                             ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 8 ; Push offset                                                                                                                                          ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                     ; stack_depth = 0
                    .block_5_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 2
                    CONST 0                                                                                                                                                            ; stack_depth = 3
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 4
                    CONST 12                                                                                                                                                           ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                         ; stack_depth = 4
                    CONST 65                                                                                                                                                           ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    CONST 8                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 255                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 0                                                                                                                                                            ; stack_depth = 4
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 5
                    CONST 8                                                                                                                                                            ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 5
                    SUB                                                                                                                                                                ; stack_depth = 4
                    CONST 8                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 255                                                                                                                                                          ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 255                                                                                                                                                          ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 4 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                          ; stack_depth = 1
                    CONST 255                                                                                                                                                          ; stack_depth = 2
                    EQ                                                                                                                                                                 ; stack_depth = 1
                    JZ .if_14_else ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 44                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                     ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .block_4_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 44                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 3                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                         ; ** ERROR: memarg.align is not 2 for LOAD8S algin= 0                                                                                                         ; stack_depth = 2
                        LOAD8_S ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                     ; stack_depth = 2
                        CALL @func_6                                                                                                                                                   ; stack_depth = 2
                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                        ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .block_4_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 24                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                     ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 24 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                    ; stack_depth = 0
                        JMP .loop_7_start ; relative depth = 2 entry depth = 0                                                                                                         ; stack_depth = 0
                    .if_14_else: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    .if_14_end: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 8                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 3
                    CONST 6                                                                                                                                                            ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 8 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 28                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 2
                    CONST 6                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 28 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 28                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    GE_U                                                                                                                                                               ; stack_depth = 1
                    JZ .if_15_else ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 28                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 2
                        CONST 8                                                                                                                                                        ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 28 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 20                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 56                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                     ; stack_depth = 2
                        GE_U                                                                                                                                                           ; stack_depth = 1
                        JZ .if_16_else ; label = @6                                                                                                                                    ; stack_depth = 0
                            CONST 276                                                                                                                                                  ; stack_depth = 1
                            CONST 34                                                                                                                                                   ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                 ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST -1                                                                                                                                                   ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 12 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                ; stack_depth = 0
                            JMP .block_4_end ; relative depth = 2 entry depth = 0                                                                                                      ; stack_depth = 0
                        .if_16_else: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        .if_16_end: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 8                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                      ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 28                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 255                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 60                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 20                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_TEE $3                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 20 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $3                                                                                                                                                   ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                      ; stack_depth = 0
                    .if_15_else: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    .if_15_end: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 24                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                         ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 24 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                        ; stack_depth = 0
                    JMP .loop_7_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .block_4_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
            .loop_7_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            .block_6_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                .block_7_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 28                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    LE_U                                                                                                                                                               ; stack_depth = 1
                    JZ .if_17_else ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 8                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                      ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 28                                                                                                                                                       ; stack_depth = 4
                        ADD                                                                                                                                                            ; stack_depth = 3
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .block_7_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                    .if_17_else: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    .if_17_end: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST -1                                                                                                                                                           ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                    JMP .block_6_end ; relative depth = 1 entry depth = 0                                                                                                              ; stack_depth = 0
                .block_7_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
                .block_8_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 12                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                         ; stack_depth = 1
                    JIF .block_8_end ; relative depth = 0 entry depth = 0                                                                                                              ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 32                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    JIF .block_8_end ; relative depth = 0 entry depth = 0                                                                                                              ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 52                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 48                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 44                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_SET $6                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 28                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SHR_U                                                                                                                                                              ; stack_depth = 1
                    LOCAL_SET $7                                                                                                                                                       ; stack_depth = 0
                    CONST @global_0                                                                                                                                                    ; stack_depth = 1
                    LOAD32 ; global.get 0                                                                                                                                              ; stack_depth = 1
                    CONST 32                                                                                                                                                           ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 0
                    CONST @global_0 ; Push global address                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; global.set 0                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 24 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 20 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 24                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 16 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 8 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                         ; stack_depth = 0
                    .block_9_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        .loop_8_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 8                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                  ; stack_depth = 1
                            JZ .if_18_else ; label = @7                                                                                                                                ; stack_depth = 0
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 1
                                CONST 16                                                                                                                                               ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                             ; stack_depth = 1
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 1
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 2
                                CONST 20                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                             ; stack_depth = 2
                                GE_U                                                                                                                                                   ; stack_depth = 1
                                JZ .if_19_else ; label = @8                                                                                                                            ; stack_depth = 0
                                    CONST 276                                                                                                                                          ; stack_depth = 1
                                    CONST 34                                                                                                                                           ; stack_depth = 2
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                         ; stack_depth = 0
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 1
                                    CONST -1                                                                                                                                           ; stack_depth = 2
                                    LOCAL_SET $9 ; Pop value into temp local                                                                                                           ; stack_depth = 1
                                    CONST 28 ; Push offset                                                                                                                             ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $9 ; Restore Value                                                                                                                       ; stack_depth = 2
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                        ; stack_depth = 0
                                    JMP .block_9_end ; relative depth = 3 entry depth = 0                                                                                              ; stack_depth = 0
                                .if_19_else: ; label = @7 entry depth = 0                                                                                                              ; stack_depth = 0
                                .if_19_end: ; label = @7 entry depth = 0                                                                                                               ; stack_depth = 0
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 2
                                CONST 24                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                             ; stack_depth = 2
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 3
                                CONST 16                                                                                                                                               ; stack_depth = 4
                                ADD                                                                                                                                                    ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                             ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                 ; ** ERROR: memarg.align is not 2 for LOAD8S algin= 0                                                                                                 ; stack_depth = 2
                                LOAD8_S ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                             ; stack_depth = 2
                                LOCAL_SET $9 ; Pop value into temp local                                                                                                               ; stack_depth = 1
                                CONST 4 ; Push offset                                                                                                                                  ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_GET $9 ; Restore Value                                                                                                                           ; stack_depth = 2
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                             ; stack_depth = 0
                                .block_10_start: ; label = @8                                                                                                                          ; stack_depth = 0
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 1
                                    CONST 4                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                          ; stack_depth = 1
                                    CONST 61                                                                                                                                           ; stack_depth = 2
                                    EQ                                                                                                                                                 ; stack_depth = 1
                                    JZ .if_20_else ; label = @9                                                                                                                        ; stack_depth = 0
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 1
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 2
                                        CONST 8                                                                                                                                        ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                      ; stack_depth = 2
                                        CONST 1                                                                                                                                        ; stack_depth = 3
                                        SUB                                                                                                                                            ; stack_depth = 2
                                        LOCAL_SET $9 ; Pop value into temp local                                                                                                       ; stack_depth = 1
                                        CONST 8 ; Push offset                                                                                                                          ; stack_depth = 2
                                        ADD                                                                                                                                            ; stack_depth = 1
                                        LOCAL_GET $9 ; Restore Value                                                                                                                   ; stack_depth = 2
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                     ; stack_depth = 0
                                        JMP .block_10_end ; relative depth = 1 entry depth = 0                                                                                         ; stack_depth = 0
                                    .if_20_else: ; label = @8 entry depth = 0                                                                                                          ; stack_depth = 0
                                    .if_20_end: ; label = @8 entry depth = 0                                                                                                           ; stack_depth = 0
                                    .block_11_start: ; label = @9                                                                                                                      ; stack_depth = 0
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 1
                                        CONST 12                                                                                                                                       ; stack_depth = 2
                                        ADD                                                                                                                                            ; stack_depth = 1
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                     ; stack_depth = 1
                                        JZ .if_21_else ; label = @10                                                                                                                   ; stack_depth = 0
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 1
                                            CONST 12                                                                                                                                   ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            CONST 4                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                  ; stack_depth = 2
                                            CALL @func_6                                                                                                                               ; stack_depth = 2
                                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                    ; stack_depth = 1
                                            JIF .block_11_end ; relative depth = 1 entry depth = 0                                                                                     ; stack_depth = 0
                                        .if_21_else: ; label = @9 entry depth = 0                                                                                                      ; stack_depth = 0
                                        .if_21_end: ; label = @9 entry depth = 0                                                                                                       ; stack_depth = 0
                                        CONST 276                                                                                                                                      ; stack_depth = 1
                                        CONST 22                                                                                                                                       ; stack_depth = 2
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                     ; stack_depth = 0
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 1
                                        CONST -1                                                                                                                                       ; stack_depth = 2
                                        LOCAL_SET $9 ; Pop value into temp local                                                                                                       ; stack_depth = 1
                                        CONST 28 ; Push offset                                                                                                                         ; stack_depth = 2
                                        ADD                                                                                                                                            ; stack_depth = 1
                                        LOCAL_GET $9 ; Restore Value                                                                                                                   ; stack_depth = 2
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                    ; stack_depth = 0
                                        JMP .block_9_end ; relative depth = 4 entry depth = 0                                                                                          ; stack_depth = 0
                                    .block_11_end: ; label = @8 entry depth = 0                                                                                                        ; stack_depth = 0
                                .block_10_end: ; label = @7 entry depth = 0                                                                                                            ; stack_depth = 0
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 1
                                CONST 16                                                                                                                                               ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                             ; stack_depth = 1
                                LOCAL_TEE $2                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $2                                                                                                                                           ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 2
                                CONST 1                                                                                                                                                ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                             ; stack_depth = 0
                                JMP .loop_8_start ; relative depth = 1 entry depth = 0                                                                                                 ; stack_depth = 0
                            .if_18_else: ; label = @6 entry depth = 0                                                                                                                  ; stack_depth = 0
                            .if_18_end: ; label = @6 entry depth = 0                                                                                                                   ; stack_depth = 0
                        .loop_8_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        LOCAL_SET $9 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 28 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $9 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                    ; stack_depth = 0
                    .block_9_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 28                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 32                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 0
                    CONST @global_0 ; Push global address                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; global.set 0                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                .block_8_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
            .block_6_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 0
            .block_12_start: ; label = @3                                                                                                                                              ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 12                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                             ; stack_depth = 1
                JZ .if_22_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 20 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                        ; stack_depth = 0
                    JMP .block_12_end ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_22_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_22_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 44                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                             ; stack_depth = 1
                JZ .if_23_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    .loop_9_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 24                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 48                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                     ; stack_depth = 2
                        LT_U                                                                                                                                                           ; stack_depth = 1
                        JZ .if_24_else ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 44                                                                                                                                                   ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                 ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 52                                                                                                                                                   ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                 ; stack_depth = 2
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 3
                            CONST 24                                                                                                                                                   ; stack_depth = 4
                            ADD                                                                                                                                                        ; stack_depth = 3
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                             ; ** ERROR: memarg.align is not 2 for LOAD8S algin= 0                                                                                                     ; stack_depth = 2
                            LOAD8_S ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                 ; stack_depth = 2
                            CALL @func_6                                                                                                                                               ; stack_depth = 2
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            NE                                                                                                                                                         ; stack_depth = 1
                            JMP .if_24_end ; Jumping over else                                                                                                                         ; stack_depth = 1
                        .if_24_else: ; label = @6 entry depth = 0                                                                                                                      ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 1
                        .if_24_end: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        JZ .if_25_else ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 24                                                                                                                                                   ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                 ; stack_depth = 2
                            CONST 1                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_SET $9 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 24 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $9 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                ; stack_depth = 0
                            JMP .loop_9_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_25_else: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        .if_25_end: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                    .loop_9_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                .if_23_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_23_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
            .block_12_end: ; label = @2 entry depth = 0                                                                                                                                ; stack_depth = 0
            .block_13_start: ; label = @3                                                                                                                                              ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 36                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                             ; stack_depth = 1
                JZ .if_26_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 36                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 52                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                         ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    JMP .block_13_end ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_26_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_26_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 24                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 48                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                             ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_27_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    CONST 276                                                                                                                                                          ; stack_depth = 1
                    CONST 22                                                                                                                                                           ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST -1                                                                                                                                                           ; stack_depth = 2
                    LOCAL_SET $9 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                .if_27_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_27_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
            .block_13_end: ; label = @2 entry depth = 0                                                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 40                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 1
            JZ .if_28_else ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 40                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 20                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                             ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
            .if_28_else: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            .if_28_end: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 12                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST -64                                                                                                                                                                  ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $9 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $9 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            JZ .if_29_else ; label = @3                                                                                                                                                ; stack_depth = 0
                CONST -3                                                                                                                                                               ; stack_depth = 1
                LOCAL_SET $5                                                                                                                                                           ; stack_depth = 0
                JMP .block_0_end ; relative depth = 2 entry depth = 0                                                                                                                  ; stack_depth = 0
            .if_29_else: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            .if_29_end: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            CONST 12                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JZ .if_30_else ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $8                                                                                                                                                           ; stack_depth = 1
                CONST 1                                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $8                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 2
                EQ                                                                                                                                                                     ; stack_depth = 1
                JIF .block_0_end ; relative depth = 2 entry depth = 0                                                                                                                  ; stack_depth = 0
                JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                 ; stack_depth = 0
            .if_30_else: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            .if_30_end: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
        CONST -4                                                                                                                                                                       ; stack_depth = 1
        LOCAL_SET $5                                                                                                                                                                   ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    CONST 80                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $9 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $9 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@__errno_location:
    CONST 276                                                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_6:
    CONST 0 ; 0/3 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/3 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/3 local                                                                                                                                                                ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        .block_1_start: ; label = @2                                                                                                                                                   ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 255                                                                                                                                                                  ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 1
            JZ .if_0_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 1
                CONST 3                                                                                                                                                                ; stack_depth = 2
                AND                                                                                                                                                                    ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    .loop_0_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $-2                                                                                                                                                  ; stack_depth = 1
                        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                       ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 3
                        CONST 255                                                                                                                                                      ; stack_depth = 4
                        AND                                                                                                                                                            ; stack_depth = 3
                        EQ                                                                                                                                                             ; stack_depth = 2
                        OR                                                                                                                                                             ; stack_depth = 1
                        JIF .block_1_end ; relative depth = 3 entry depth = 0                                                                                                          ; stack_depth = 0
                        LOCAL_GET $-2                                                                                                                                                  ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $-2                                                                                                                                                  ; stack_depth = 1
                        CONST 3                                                                                                                                                        ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        JIF .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                         ; stack_depth = 0
                    .loop_0_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                .if_1_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
                .block_2_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 1
                    CONST -1                                                                                                                                                           ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 16843009                                                                                                                                                     ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    CONST -2139062144                                                                                                                                                  ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    JIF .block_2_end ; relative depth = 0 entry depth = 0                                                                                                              ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 16843009                                                                                                                                                     ; stack_depth = 2
                    MUL                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    .loop_1_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST -1                                                                                                                                                       ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 16843009                                                                                                                                                 ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST -2139062144                                                                                                                                              ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        JIF .block_2_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                        LOCAL_GET $-2                                                                                                                                                  ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                      ; stack_depth = 1
                        LOCAL_SET $0                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $-2                                                                                                                                                  ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $-2                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 16843009                                                                                                                                                 ; stack_depth = 2
                        SUB                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST -1                                                                                                                                                       ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST -2139062144                                                                                                                                              ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .loop_1_start ; relative depth = 0 entry depth = 0                                                                                                         ; stack_depth = 0
                    .loop_1_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                .block_2_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
                .loop_2_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 1
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 1
                    JZ .if_2_else ; label = @5                                                                                                                                         ; stack_depth = 0
                        LOCAL_GET $-2                                                                                                                                                  ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $-2                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 2
                        CONST 255                                                                                                                                                      ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        NE                                                                                                                                                             ; stack_depth = 1
                        JIF .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                         ; stack_depth = 0
                    .if_2_else: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    .if_2_end: ; label = @4 entry depth = 0                                                                                                                            ; stack_depth = 0
                .loop_2_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                JMP .block_0_end ; relative depth = 2 entry depth = 0                                                                                                                  ; stack_depth = 1
            .if_0_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 1
            .if_0_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 1
            .block_3_start: ; label = @3                                                                                                                                               ; stack_depth = 1
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 2
                LOCAL_SET $0                                                                                                                                                           ; stack_depth = 1
                .block_4_start: ; label = @4                                                                                                                                           ; stack_depth = 1
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 2
                    CONST 3                                                                                                                                                            ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    JZ .if_3_else ; label = @5                                                                                                                                         ; stack_depth = 1
                        .loop_3_start: ; label = @6                                                                                                                                    ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                   ; stack_depth = 2
                            CONST 0                                                                                                                                                    ; stack_depth = 3
                            EQ                                                                                                                                                         ; stack_depth = 2
                            JIF .block_4_end ; relative depth = 2 entry depth = 1                                                                                                      ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 1                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 3                                                                                                                                                    ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            JIF .loop_3_start ; relative depth = 0 entry depth = 1                                                                                                     ; stack_depth = 1
                        .loop_3_end: ; label = @5 entry depth = 1                                                                                                                      ; stack_depth = 1
                    .if_3_else: ; label = @4 entry depth = 1                                                                                                                           ; stack_depth = 1
                    .if_3_end: ; label = @4 entry depth = 1                                                                                                                            ; stack_depth = 1
                    .loop_4_start: ; label = @5                                                                                                                                        ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 2
                        CONST 4                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                      ; stack_depth = 2
                        LOCAL_TEE $2                                                                                                                                                   ; stack_depth = 2
                        CONST -1                                                                                                                                                       ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 3
                        CONST 16843009                                                                                                                                                 ; stack_depth = 4
                        SUB                                                                                                                                                            ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        CONST -2139062144                                                                                                                                              ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        CONST 0                                                                                                                                                        ; stack_depth = 3
                        EQ                                                                                                                                                             ; stack_depth = 2
                        JIF .loop_4_start ; relative depth = 0 entry depth = 1                                                                                                         ; stack_depth = 1
                    .loop_4_end: ; label = @4 entry depth = 1                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    CONST 255                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 0                                                                                                                                                            ; stack_depth = 4
                    EQ                                                                                                                                                                 ; stack_depth = 3
                    JIF .block_3_end ; relative depth = 1 entry depth = 1                                                                                                              ; stack_depth = 2
                    SEEK_SP -1 ; DROP                                                                                                                                                  ; stack_depth = 1
                    .loop_5_start: ; label = @5                                                                                                                                        ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                       ; stack_depth = 2
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 2
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 2
                        JIF .loop_5_start ; relative depth = 0 entry depth = 1                                                                                                         ; stack_depth = 1
                    .loop_5_end: ; label = @4 entry depth = 1                                                                                                                          ; stack_depth = 1
                .block_4_end: ; label = @3 entry depth = 1                                                                                                                             ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
            .block_3_end: ; label = @2 entry depth = 1                                                                                                                                 ; stack_depth = 2
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 2
        .block_1_end: ; label = @1 entry depth = 0                                                                                                                                     ; stack_depth = 2
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 3
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 3
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 3
    CONST 0                                                                                                                                                                            ; stack_depth = 4
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 5
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    CONST 255                                                                                                                                                                          ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    EQ                                                                                                                                                                                 ; stack_depth = 5
    CALL @select                                                                                                                                                                       ; stack_depth = 5
    SEEK_SP -2 ; Adjust stack after select                                                                                                                                             ; stack_depth = 3
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 2
    RET                                                                                                                                                                                ; stack_depth = 2
     ; Should have returned                                                                                                                                                            ; stack_depth = 2
@stackSave:
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@stackRestore:
    CONST 0 ; 0/1 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $0 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $0 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@stackAlloc:
    CONST 0 ; 0/1 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST -16                                                                                                                                                                          ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $0 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $0 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 4384

@global_1:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[248]= 0

@data_0:
;pos=256
    u8[16]= 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16

@dummy_1:
    u8[65264]= 0 ;272

;end of data pos=65536
