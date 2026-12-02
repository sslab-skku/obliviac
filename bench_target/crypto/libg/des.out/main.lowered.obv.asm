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


@entry:
    CONST 0 ; 0/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/46 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 12/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 13/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 14/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 15/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 16/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 17/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 18/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 19/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 20/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 21/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 22/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 23/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 24/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 25/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 26/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 27/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 28/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 29/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 30/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 31/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 32/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 33/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 34/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 35/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 36/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 37/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 38/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 39/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 40/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 41/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 42/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 43/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 44/46 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 45/46 local                                                                                                                                                              ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 256                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $45 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $45 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    CONST 2499                                                                                                                                                                         ; stack_depth = 1
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 1
    CONST 2497                                                                                                                                                                         ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    CONST 2496                                                                                                                                                                         ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 3
    LOCAL_TEE $5                                                                                                                                                                       ; stack_depth = 3
    CONST 24                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    CONST 2498                                                                                                                                                                         ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_TEE $7                                                                                                                                                                       ; stack_depth = 1
    CONST 2500                                                                                                                                                                         ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    CONST 16711680                                                                                                                                                                     ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    CONST 65280                                                                                                                                                                        ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHR_U                                                                                                                                                                              ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    CONST 252645135                                                                                                                                                                    ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    CONST -269488145                                                                                                                                                                   ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 2
    CONST 269488144                                                                                                                                                                    ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 1
    CONST 7                                                                                                                                                                            ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    CONST 60                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 320                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 2                                                                                                                                                                            ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 1                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 3                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 15                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 1                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 23                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 2                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 7                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 10                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 6                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 18                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 5                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    CONST 26                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 320                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    CONST 268435455                                                                                                                                                                    ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $6                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    CONST 6                                                                                                                                                                            ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    CONST 60                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 256                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 2                                                                                                                                                                            ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 15                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 2                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 3                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 14                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 1                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 22                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 3                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 7                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 11                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 6                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 19                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 5                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 2
    CONST 3                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 28                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CONST 256                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    CONST 268435455                                                                                                                                                                    ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $8                                                                                                                                                                       ; stack_depth = 0
    CONST -16                                                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $9                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $9                                                                                                                                                                   ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 2
            CONST 28                                                                                                                                                                   ; stack_depth = 3
            LOCAL_GET $9                                                                                                                                                               ; stack_depth = 4
            CONST 400                                                                                                                                                                  ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 4
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 4
            SUB                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 2
            CONST 17                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            CONST 268435456                                                                                                                                                            ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 4
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            LOCAL_TEE $4                                                                                                                                                               ; stack_depth = 3
            CONST 512                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 15                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            CONST 536870912                                                                                                                                                            ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 10                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $7                                                                                                                                                               ; stack_depth = 3
            CONST 134217728                                                                                                                                                            ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 22                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 67108864                                                                                                                                                             ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 2                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 33554432                                                                                                                                                             ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 2097152                                                                                                                                                              ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 11                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 1048576                                                                                                                                                              ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 6                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 262144                                                                                                                                                               ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 131072                                                                                                                                                               ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 65536                                                                                                                                                                ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 2                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 8192                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 4096                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 9                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 1024                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 7                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 256                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 7                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 32                                                                                                                                                                   ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 21                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 2                                                                                                                                                                    ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 268435455                                                                                                                                                            ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $8                                                                                                                                                               ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 16777216                                                                                                                                                             ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 3
            CONST 3                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 524288                                                                                                                                                               ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 268435455                                                                                                                                                            ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 3
            CONST 14                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 3
            CONST 2056                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            CONST 3                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            CONST 17                                                                                                                                                                   ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            CONST 2                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 3
            CONST 512                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 4
            CONST 2                                                                                                                                                                    ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            CONST 131072                                                                                                                                                               ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 5
            CONST 24                                                                                                                                                                   ; stack_depth = 6
            SHR_U                                                                                                                                                                      ; stack_depth = 5
            CONST 1                                                                                                                                                                    ; stack_depth = 6
            AND                                                                                                                                                                        ; stack_depth = 5
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 6
            CONST 26                                                                                                                                                                   ; stack_depth = 7
            SHR_U                                                                                                                                                                      ; stack_depth = 6
            CONST 2                                                                                                                                                                    ; stack_depth = 7
            AND                                                                                                                                                                        ; stack_depth = 6
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 7
            CONST 18                                                                                                                                                                   ; stack_depth = 8
            SHR_U                                                                                                                                                                      ; stack_depth = 7
            CONST 4                                                                                                                                                                    ; stack_depth = 8
            AND                                                                                                                                                                        ; stack_depth = 7
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 8
            CONST 10                                                                                                                                                                   ; stack_depth = 9
            SHR_U                                                                                                                                                                      ; stack_depth = 8
            CONST 16                                                                                                                                                                   ; stack_depth = 9
            AND                                                                                                                                                                        ; stack_depth = 8
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 9
            CONST 5                                                                                                                                                                   ; stack_depth = 10
            SHR_U                                                                                                                                                                      ; stack_depth = 9
            CONST 32                                                                                                                                                                  ; stack_depth = 10
            AND                                                                                                                                                                        ; stack_depth = 9
            LOCAL_GET $4                                                                                                                                                              ; stack_depth = 10
            CONST 1                                                                                                                                                                   ; stack_depth = 11
            SHR_U                                                                                                                                                                     ; stack_depth = 10
            CONST 1024                                                                                                                                                                ; stack_depth = 11
            AND                                                                                                                                                                       ; stack_depth = 10
            LOCAL_GET $4                                                                                                                                                              ; stack_depth = 11
            CONST 6                                                                                                                                                                   ; stack_depth = 12
            SHL                                                                                                                                                                       ; stack_depth = 11
            CONST 2048                                                                                                                                                                ; stack_depth = 12
            AND                                                                                                                                                                       ; stack_depth = 11
            LOCAL_GET $4                                                                                                                                                              ; stack_depth = 12
            CONST 4                                                                                                                                                                   ; stack_depth = 13
            SHR_U                                                                                                                                                                     ; stack_depth = 12
            CONST 4096                                                                                                                                                                ; stack_depth = 13
            AND                                                                                                                                                                       ; stack_depth = 12
            LOCAL_GET $4                                                                                                                                                              ; stack_depth = 13
            CONST 13                                                                                                                                                                  ; stack_depth = 14
            SHR_U                                                                                                                                                                     ; stack_depth = 13
            CONST 8192                                                                                                                                                                ; stack_depth = 14
            AND                                                                                                                                                                       ; stack_depth = 13
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 14
            CONST 10                                                                                                                                                                  ; stack_depth = 15
            SHR_U                                                                                                                                                                     ; stack_depth = 14
            CONST 65536                                                                                                                                                               ; stack_depth = 15
            AND                                                                                                                                                                       ; stack_depth = 14
            LOCAL_GET $7                                                                                                                                                              ; stack_depth = 15
            CONST 262144                                                                                                                                                              ; stack_depth = 16
            AND                                                                                                                                                                       ; stack_depth = 15
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 16
            CONST 1                                                                                                                                                                   ; stack_depth = 17
            SHR_U                                                                                                                                                                     ; stack_depth = 16
            CONST 1048576                                                                                                                                                             ; stack_depth = 17
            AND                                                                                                                                                                       ; stack_depth = 16
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 17
            CONST 9                                                                                                                                                                   ; stack_depth = 18
            SHL                                                                                                                                                                       ; stack_depth = 17
            CONST 2097152                                                                                                                                                             ; stack_depth = 18
            AND                                                                                                                                                                       ; stack_depth = 17
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 18
            CONST 6                                                                                                                                                                   ; stack_depth = 19
            SHL                                                                                                                                                                       ; stack_depth = 18
            CONST 16777216                                                                                                                                                            ; stack_depth = 19
            AND                                                                                                                                                                       ; stack_depth = 18
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 19
            CONST 18                                                                                                                                                                  ; stack_depth = 20
            SHL                                                                                                                                                                       ; stack_depth = 19
            CONST 34078720                                                                                                                                                            ; stack_depth = 20
            AND                                                                                                                                                                       ; stack_depth = 19
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 20
            CONST 14                                                                                                                                                                  ; stack_depth = 21
            SHL                                                                                                                                                                       ; stack_depth = 20
            CONST 134217728                                                                                                                                                           ; stack_depth = 21
            AND                                                                                                                                                                       ; stack_depth = 20
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 21
            CONST 4                                                                                                                                                                   ; stack_depth = 22
            SHL                                                                                                                                                                       ; stack_depth = 21
            CONST 603979776                                                                                                                                                           ; stack_depth = 22
            AND                                                                                                                                                                       ; stack_depth = 21
            LOCAL_GET $3                                                                                                                                                              ; stack_depth = 22
            CONST 28                                                                                                                                                                  ; stack_depth = 23
            SHL                                                                                                                                                                       ; stack_depth = 22
            CONST 268435456                                                                                                                                                           ; stack_depth = 23
            AND                                                                                                                                                                       ; stack_depth = 22
            LOCAL_GET $4                                                                                                                                                              ; stack_depth = 23
            CONST 256                                                                                                                                                                 ; stack_depth = 24
            AND                                                                                                                                                                       ; stack_depth = 23
            OR                                                                                                                                                                        ; stack_depth = 22
            OR                                                                                                                                                                        ; stack_depth = 21
            OR                                                                                                                                                                        ; stack_depth = 20
            OR                                                                                                                                                                        ; stack_depth = 19
            OR                                                                                                                                                                        ; stack_depth = 18
            OR                                                                                                                                                                        ; stack_depth = 17
            OR                                                                                                                                                                        ; stack_depth = 16
            OR                                                                                                                                                                        ; stack_depth = 15
            OR                                                                                                                                                                        ; stack_depth = 14
            OR                                                                                                                                                                        ; stack_depth = 13
            OR                                                                                                                                                                        ; stack_depth = 12
            OR                                                                                                                                                                        ; stack_depth = 11
            OR                                                                                                                                                                        ; stack_depth = 10
            OR                                                                                                                                                                         ; stack_depth = 9
            OR                                                                                                                                                                         ; stack_depth = 8
            OR                                                                                                                                                                         ; stack_depth = 7
            OR                                                                                                                                                                         ; stack_depth = 6
            OR                                                                                                                                                                         ; stack_depth = 5
            OR                                                                                                                                                                         ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $9                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $9                                                                                                                                                               ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 124                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 128                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $6                                                                                                                                                               ; stack_depth = 0
            .loop_1_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 1
                CONST 32                                                                                                                                                               ; stack_depth = 2
                GE_U                                                                                                                                                                   ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    .block_0_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        CONST 2532                                                                                                                                                     ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                      ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 24                                                                                                                                                       ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 8                                                                                                                                                        ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        CONST 16711680                                                                                                                                                 ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        OR                                                                                                                                                             ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 8                                                                                                                                                        ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        CONST 65280                                                                                                                                                    ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 24                                                                                                                                                       ; stack_depth = 4
                        SHR_U                                                                                                                                                          ; stack_depth = 3
                        OR                                                                                                                                                             ; stack_depth = 2
                        OR                                                                                                                                                             ; stack_depth = 1
                        LOCAL_TEE $5                                                                                                                                                   ; stack_depth = 1
                        CONST 2528                                                                                                                                                     ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                      ; stack_depth = 2
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 2
                        CONST 24                                                                                                                                                       ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 8                                                                                                                                                        ; stack_depth = 4
                        SHL                                                                                                                                                            ; stack_depth = 3
                        CONST 16711680                                                                                                                                                 ; stack_depth = 4
                        AND                                                                                                                                                            ; stack_depth = 3
                        OR                                                                                                                                                             ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 8                                                                                                                                                        ; stack_depth = 4
                        SHR_U                                                                                                                                                          ; stack_depth = 3
                        CONST 65280                                                                                                                                                    ; stack_depth = 4
                        AND                                                                                                                                                            ; stack_depth = 3
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 4
                        CONST 24                                                                                                                                                       ; stack_depth = 5
                        SHR_U                                                                                                                                                          ; stack_depth = 4
                        OR                                                                                                                                                             ; stack_depth = 3
                        OR                                                                                                                                                             ; stack_depth = 2
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 2
                        CONST 4                                                                                                                                                        ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        CONST 252645135                                                                                                                                                ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $7                                                                                                                                                   ; stack_depth = 1
                        CONST 16                                                                                                                                                       ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $5                                                                                                                                                   ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 2
                        CONST 65535                                                                                                                                                    ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $5                                                                                                                                                   ; stack_depth = 1
                        CONST 2                                                                                                                                                        ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 16                                                                                                                                                       ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $7                                                                                                                                                   ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        CONST 858993459                                                                                                                                                ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 2                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $5                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $5                                                                                                                                                   ; stack_depth = 1
                        CONST 8                                                                                                                                                        ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        CONST 16711935                                                                                                                                                 ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 8                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $5                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        CALL @func_1                                                                                                                                                   ; stack_depth = 2
                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                        ; stack_depth = 1
                        LOCAL_TEE $5                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        LOCAL_TEE $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        CONST -1431655766                                                                                                                                              ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        CALL @func_1                                                                                                                                                   ; stack_depth = 2
                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                        ; stack_depth = 1
                        LOCAL_SET $11                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $5                                                                                                                                                   ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $10                                                                                                                                                  ; stack_depth = 1
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                      ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 22                                                                                                                                                       ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 252                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 1216                                                                                                                                                     ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $12                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 14                                                                                                                                                       ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 252                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 960                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $13                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 6                                                                                                                                                        ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 252                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 704                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $14                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 63                                                                                                                                                       ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 2                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        CONST 448                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $15                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                      ; stack_depth = 1
                        LOCAL_GET $10                                                                                                                                                  ; stack_depth = 2
                        CONST 28                                                                                                                                                       ; stack_depth = 3
                        CALL @func_1                                                                                                                                                   ; stack_depth = 3
                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                        ; stack_depth = 2
                        XOR                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        CONST 22                                                                                                                                                       ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 252                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 2240                                                                                                                                                     ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $16                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 14                                                                                                                                                       ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 252                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 1984                                                                                                                                                     ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $17                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 6                                                                                                                                                        ; stack_depth = 2
                        SHR_U                                                                                                                                                          ; stack_depth = 1
                        CONST 252                                                                                                                                                      ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 1728                                                                                                                                                     ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $18                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 63                                                                                                                                                       ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 2                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        CONST 1472                                                                                                                                                     ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $19                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 3
                        CONST 0                                                                                                                                                        ; stack_depth = 4
                        GT_S                                                                                                                                                           ; stack_depth = 3
                        CALL @select                                                                                                                                                   ; stack_depth = 3
                        SEEK_SP -2 ; Adjust stack after select                                                                                                                         ; stack_depth = 1
                        LOCAL_SET $6                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 124                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 124, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $20                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 120                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 120, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $21                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 116                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 116, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $22                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 112                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 112, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $23                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 108                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $24                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 104                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $25                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 100                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_SET $26                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 96                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $27                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 92                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $28                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 88                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $29                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 84                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $30                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 80                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $31                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 76                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $32                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 72                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $33                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 68                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $34                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 64                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $35                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 60                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $36                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 56                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $37                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 52                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $38                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 48                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $39                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 44                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $40                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 40                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $41                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 36                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $42                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 32                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $43                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 28                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $44                                                                                                                                                  ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 24                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $3                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 20                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $4                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 16                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $8                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 12                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_SET $9                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 8                                                                                                                                                        ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                      ; stack_depth = 1
                        LOCAL_SET $7                                                                                                                                                   ; stack_depth = 0
                        .loop_2_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $6                                                                                                                                               ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            EQ                                                                                                                                                         ; stack_depth = 1
                            JIF .block_0_end ; relative depth = 1 entry depth = 0                                                                                                      ; stack_depth = 0
                            LOCAL_GET $16                                                                                                                                              ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $17                                                                                                                                              ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            LOCAL_GET $18                                                                                                                                              ; stack_depth = 3
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 3
                            LOCAL_GET $19                                                                                                                                              ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 4
                            LOCAL_GET $12                                                                                                                                              ; stack_depth = 5
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 5
                            LOCAL_GET $13                                                                                                                                              ; stack_depth = 6
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 6
                            LOCAL_GET $14                                                                                                                                              ; stack_depth = 7
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 7
                            LOCAL_GET $15                                                                                                                                              ; stack_depth = 8
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 8
                            XOR                                                                                                                                                        ; stack_depth = 7
                            XOR                                                                                                                                                        ; stack_depth = 6
                            XOR                                                                                                                                                        ; stack_depth = 5
                            XOR                                                                                                                                                        ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $11                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $7                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            CONST 6                                                                                                                                                    ; stack_depth = 2
                            SHR_U                                                                                                                                                      ; stack_depth = 1
                            CONST 252                                                                                                                                                  ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 704                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 448                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $9                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $10                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $8                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 6                                                                                                                                                    ; stack_depth = 2
                            SHR_U                                                                                                                                                      ; stack_depth = 1
                            CONST 252                                                                                                                                                  ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 704                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 448                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $4                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $3                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $44                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $43                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $42                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $41                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $40                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $39                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $38                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $37                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $36                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $35                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $34                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $33                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $32                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $31                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $30                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $29                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $28                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $27                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $26                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $25                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $24                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 1
                            LOCAL_GET $23                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 63                                                                                                                                                   ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 2                                                                                                                                                    ; stack_depth = 2
                            SHL                                                                                                                                                        ; stack_depth = 1
                            CONST 448                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 704                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 960                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1216                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 28                                                                                                                                                   ; stack_depth = 3
                            CALL @func_1                                                                                                                                               ; stack_depth = 3
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 2
                            LOCAL_GET $22                                                                                                                                              ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            CONST 63                                                                                                                                                   ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            CONST 1472                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 6                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1728                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 14                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 1984                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 22                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            CONST 252                                                                                                                                                  ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            CONST 2240                                                                                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 1
                            CONST 28                                                                                                                                                   ; stack_depth = 2
                            CALL @func_1                                                                                                                                               ; stack_depth = 2
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 1
                            LOCAL_GET $20                                                                                                                                              ; stack_depth = 2
                            XOR                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            CONST 2599                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 31                                                                                                                                                   ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 3
                            CONST 22                                                                                                                                                   ; stack_depth = 4
                            SHR_U                                                                                                                                                      ; stack_depth = 3
                            CONST 252                                                                                                                                                  ; stack_depth = 4
                            AND                                                                                                                                                        ; stack_depth = 3
                            CONST 2240                                                                                                                                                 ; stack_depth = 4
                            ADD                                                                                                                                                        ; stack_depth = 3
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 3
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 4
                            CONST 14                                                                                                                                                   ; stack_depth = 5
                            SHR_U                                                                                                                                                      ; stack_depth = 4
                            CONST 252                                                                                                                                                  ; stack_depth = 5
                            AND                                                                                                                                                        ; stack_depth = 4
                            CONST 1984                                                                                                                                                 ; stack_depth = 5
                            ADD                                                                                                                                                        ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 4
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 5
                            CONST 6                                                                                                                                                    ; stack_depth = 6
                            SHR_U                                                                                                                                                      ; stack_depth = 5
                            CONST 252                                                                                                                                                  ; stack_depth = 6
                            AND                                                                                                                                                        ; stack_depth = 5
                            CONST 1728                                                                                                                                                 ; stack_depth = 6
                            ADD                                                                                                                                                        ; stack_depth = 5
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 5
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 6
                            CONST 63                                                                                                                                                   ; stack_depth = 7
                            AND                                                                                                                                                        ; stack_depth = 6
                            CONST 2                                                                                                                                                    ; stack_depth = 7
                            SHL                                                                                                                                                        ; stack_depth = 6
                            CONST 1472                                                                                                                                                 ; stack_depth = 7
                            ADD                                                                                                                                                        ; stack_depth = 6
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 6
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 7
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 8
                            LOCAL_GET $21                                                                                                                                              ; stack_depth = 9
                            XOR                                                                                                                                                        ; stack_depth = 8
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 8
                            CONST 63                                                                                                                                                   ; stack_depth = 9
                            AND                                                                                                                                                        ; stack_depth = 8
                            CONST 2                                                                                                                                                    ; stack_depth = 9
                            SHL                                                                                                                                                        ; stack_depth = 8
                            CONST 448                                                                                                                                                  ; stack_depth = 9
                            ADD                                                                                                                                                        ; stack_depth = 8
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 8
                            XOR                                                                                                                                                        ; stack_depth = 7
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 8
                            CONST 6                                                                                                                                                    ; stack_depth = 9
                            SHR_U                                                                                                                                                      ; stack_depth = 8
                            CONST 252                                                                                                                                                  ; stack_depth = 9
                            AND                                                                                                                                                        ; stack_depth = 8
                            CONST 704                                                                                                                                                  ; stack_depth = 9
                            ADD                                                                                                                                                        ; stack_depth = 8
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 8
                            XOR                                                                                                                                                        ; stack_depth = 7
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 8
                            CONST 14                                                                                                                                                   ; stack_depth = 9
                            SHR_U                                                                                                                                                      ; stack_depth = 8
                            CONST 252                                                                                                                                                  ; stack_depth = 9
                            AND                                                                                                                                                        ; stack_depth = 8
                            CONST 960                                                                                                                                                  ; stack_depth = 9
                            ADD                                                                                                                                                        ; stack_depth = 8
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 8
                            XOR                                                                                                                                                        ; stack_depth = 7
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 8
                            CONST 22                                                                                                                                                   ; stack_depth = 9
                            SHR_U                                                                                                                                                      ; stack_depth = 8
                            CONST 252                                                                                                                                                  ; stack_depth = 9
                            AND                                                                                                                                                        ; stack_depth = 8
                            CONST 1216                                                                                                                                                 ; stack_depth = 9
                            ADD                                                                                                                                                        ; stack_depth = 8
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 8
                            XOR                                                                                                                                                        ; stack_depth = 7
                            XOR                                                                                                                                                        ; stack_depth = 6
                            XOR                                                                                                                                                        ; stack_depth = 5
                            XOR                                                                                                                                                        ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            CONST 31                                                                                                                                                   ; stack_depth = 4
                            CALL @func_1                                                                                                                                               ; stack_depth = 4
                            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                    ; stack_depth = 3
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 3
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            CONST -1431655766                                                                                                                                          ; stack_depth = 4
                            AND                                                                                                                                                        ; stack_depth = 3
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 3
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            CONST 1                                                                                                                                                    ; stack_depth = 4
                            SHR_U                                                                                                                                                      ; stack_depth = 3
                            OR                                                                                                                                                         ; stack_depth = 2
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 2
                            CONST 8                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 3
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            CONST 16711935                                                                                                                                             ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 8                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 3
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            CONST 858993459                                                                                                                                            ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $5                                                                                                                                               ; stack_depth = 2
                            CONST 65535                                                                                                                                                ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 3
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 3
                            CONST 16                                                                                                                                                   ; stack_depth = 4
                            SHR_U                                                                                                                                                      ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            CONST 16                                                                                                                                                   ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $1                                                                                                                                               ; stack_depth = 2
                            CONST 4                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 3
                            LOCAL_GET $5                                                                                                                                               ; stack_depth = 4
                            XOR                                                                                                                                                        ; stack_depth = 3
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            CONST 252645135                                                                                                                                            ; stack_depth = 3
                            AND                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2598                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 8                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2597                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 16                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2596                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 24                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2595                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 4                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 3
                            XOR                                                                                                                                                        ; stack_depth = 2
                            LOCAL_TEE $-1                                                                                                                                              ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2594                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 8                                                                                                                                                    ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2593                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 16                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            CONST 2592                                                                                                                                                 ; stack_depth = 1
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 2
                            CONST 24                                                                                                                                                   ; stack_depth = 3
                            SHR_U                                                                                                                                                      ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $6                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            SUB                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $6                                                                                                                                               ; stack_depth = 0
                            JMP .loop_2_start ; relative depth = 0 entry depth = 0                                                                                                     ; stack_depth = 0
                        .loop_2_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        EXIT ; Unreachable                                                                                                                                             ; stack_depth = 0
                    .block_0_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 0
                    JMP .if_1_end ; Jumping over else                                                                                                                                  ; stack_depth = 0
                .if_1_else: ; label = @4 entry depth = 0                                                                                                                               ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $6                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_1_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $45 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $45 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        CONST 1234567890                                                                                                                                                               ; stack_depth = 1
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 1
    SEEK_SP -1 ; DROP                                                                                                                                                                  ; stack_depth = 0
    CONST 1234567890                                                                                                                                                                   ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_1:
    CONST 0 ; 0/1 local                                                                                                                                                                ; stack_depth = 0
    CONST -1                                                                                                                                                                           ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 31                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    CONST -1                                                                                                                                                                           ; stack_depth = 2
    CONST 0                                                                                                                                                                            ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    CONST 31                                                                                                                                                                           ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 2688

@global_1:
    u32[1]= 2496

@global_2:
    u32[1]= 2528

@global_3:
    u32[1]= 2592

@global_4:
    u32[1]= 0

@global_5:
    u32[1]= 0

@global_6:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[232]= 0

@data_0:
;pos=260
    u8[140]= 1 0 0 0 0 1 0 0 1 1 0 0 0 0 1 0 1 0 1 0 0 1 1 0 1 1 1 0 0 0 0 1 1 0 0 1 0 1 0 1 1 1 0 1 0 0 1 1 1 0 1 1 0 1 1 1 1 1 1 1 0 0 0 0 0 0 0 1 0 0 1 0 0 0 1 1 0 1 0 0 0 1 0 1 0 1 1 0 0 1 1 1 1 0 0 0 1 0 0 1 1 0 1 0 1 0 1 1 1 1 0 0 1 1 0 1 1 1 1 0 1 1 1 1 1 1 2 2 2 2 2 2 1 2 2 2 2 2 2 1

@dummy_1:
    u8[48]= 0

@data_1:
;pos=448
    u8[98]= 64 16 0 16 0 16 0 0 0 0 4 0 64 16 4 16 0 0 0 16 64 16 0 16 64 0 0 0 0 0 0 16 64 0 4 0 0 0 4 16 64 16 4 16 0 16 4 0 0 16 4 16 64 16 4 0 0 16 0 0 64 0 0 0 0 0 4 16 64 0 0 16 0 16 0 16 64 16 0 0 0 16 4 0 64 0 4 0 64 0 4 16 0 16 4 16 64 16

@dummy_2:
    u8[10]= 0

@data_2:
;pos=556
    u8[549]= 64 0 4 16 64 0 0 16 0 16 0 16 64 16 4 0 0 0 4 0 64 16 4 0 0 0 4 0 0 16 4 16 0 16 0 0 64 0 0 0 64 0 4 16 0 16 0 0 64 16 4 0 0 16 0 16 64 0 0 0 64 0 0 16 0 0 4 16 64 0 4 16 0 0 0 16 0 0 4 0 64 16 0 16 0 0 0 0 64 16 4 16 64 0 4 0 64 0 0 16 0 0 4 16 0 16 0 16 64 16 0 16 0 0 0 0 64 16 4 16 0 16 4 0 0 16 4 0 64 16 0 0 64 16 0 0 64 0 4 0 0 0 0 16 0 16 4 16 16 0 0 32 0 0 64 32 0 64 0 0 16 64 64 32 0 0 64 32 16 0 0 0 16 64 64 32 0 0 64 0 0 64 0 32 16 64 64 0 0 0 64 0 16 0 0 32 16 0 64 0 0 64 0 32 0 0 0 32 16 64 0 0 0 0 0 0 16 0 64 0 16 64 0 32 0 64 0 0 0 64 64 0 16 64 0 32 16 0 0 0 16 0 64 32 16 0 64 32 0 0 0 0 16 64 64 0 0 64 64 32 16 64 0 0 0 64 64 0 0 64 64 32 0 0 0 32 0 64 0 32 16 0 0 0 16 0 64 32 0 64 64 0 16 64 64 32 0 0 64 0 16 64 0 0 16 0 0 32 0 0 64 0 0 64 0 32 0 0 0 32 16 64 0 0 16 0 0 32 16 64 64 32 0 64 64 0 0 0 64 32 16 64 64 0 0 64 64 32 0 0 0 0 16 0 64 32 16 0 0 0 0 64 0 0 0 0 64 32 16 64 64 0 0 64 0 0 16 0 64 0 16 64 0 32 0 0 0 0 0 64 64 32 0 0 0 32 16 0 64 0 16 64 0 32 1 32 128 0 129 32 0 0 129 32 0 0 128 0 0 0 128 32 128 0 129 0 128 0 1 0 128 0 1 32 0 0 0 0 0 0 0 32 128 0 0 32 128 0 129 32 128 0 129 0 0 0 0 0 0 0 128 0 128 0 1 0 128 0 1 0 0 0 0 32 0 0 0 0 128 0 1 32 128 0 128 0 0 0 0 0 128 0 1 32 0 0 128 32 0 0 129 0 128 0 1 0 0 0 128 32 0 0 128 0 128 0 0 32 0 0 128 32 128 0 129 32 128 0 129 0 0 0 128 0 128 0 1 0 128 0 0 32 128 0 129 32 128 0 129

@dummy_3:
    u8[12]= 0

@data_3:
;pos=1117
    u8[1379]= 32 128 0 128 32 0 0 128 0 128 0 129 0 128 0 1 0 0 0 1 32 128 0 129 32 0 0 129 32 0 0 128 0 0 0 129 32 128 0 129 0 0 0 1 0 0 0 0 32 0 0 1 0 128 0 1 32 0 0 128 32 128 0 129 0 128 0 1 32 0 0 128 32 0 0 0 0 128 0 1 32 128 0 128 0 0 0 0 0 128 0 0 32 0 0 128 32 128 0 32 128 16 128 0 128 0 128 0 128 0 0 32 128 16 0 0 0 16 0 32 0 0 0 32 0 16 128 32 128 0 128 32 0 0 128 32 128 16 128 0 128 16 128 0 0 0 128 0 128 0 128 0 0 16 0 32 0 0 0 32 0 16 128 0 128 16 0 32 0 16 0 32 128 0 128 0 0 0 0 0 0 0 128 0 128 0 0 32 128 16 0 0 0 16 128 32 0 16 0 32 0 0 128 0 0 0 0 0 128 16 0 32 128 0 0 0 128 16 128 0 0 16 128 32 128 0 0 0 0 0 0 32 128 16 0 32 0 16 128 0 0 16 0 32 128 0 128 0 0 16 128 0 128 16 128 0 128 0 0 0 0 16 128 0 128 0 128 32 0 0 0 32 128 16 128 32 128 16 0 32 0 0 0 0 128 0 0 0 0 0 128 32 128 0 0 0 128 16 128 0 0 16 0 32 0 0 128 32 0 16 0 32 128 0 128 32 0 0 128 32 0 16 0 0 128 16 0 0 0 0 0 0 128 0 128 32 128 0 0 0 0 0 128 32 0 16 128 32 128 16 128 0 128 16 0 0 0 32 0 2 0 32 4 2 8 0 4 0 0 0 0 0 8 0 0 2 8 0 4 2 8 32 0 0 8 32 4 2 8 32 4 0 0 32 0 0 0 0 0 2 0 0 4 2 0 0 0 0 0 0 4 2 0 32 4 2 8 0 0 0 8 0 4 2 8 32 0 2 0 32 0 0 8 0 4 2 0 0 4 0 0 32 4 0 8 32 4 2 0 32 0 0 0 32 4 0 8 0 0 2 8 0 0 2 8 32 4 0 8 32 0 2 0 0 0 0 0 0 4 0 8 32 0 0 0 0 4 0 8 32 0 0 0 32 0 2 8 0 4 2 8 0 4 2 0 32 4 2 0 32 4 2 0 0 0 2 0 32 0 0 0 0 4 0 8 0 4 0 0 32 0 0 8 32 4 2 8 0 0 2 8 32 0 0 8 32 4 2 8 0 0 2 0 0 4 2 8 32 4 0 0 32 4 0 8 32 0 0 0 0 0 2 0 0 0 2 8 32 4 0 0 0 0 2 8 32 0 0 0 32 4 0 8 0 0 2 0 0 4 0 8 0 4 0 8 0 0 2 0 32 0 0 1 0 0 0 1 8 2 0 0 8 2 0 1 0 66 0 0 8 0 0 1 0 0 0 0 0 64 0 0 8 2 0 1 8 64 0 0 8 0 0 1 0 2 0 1 8 64 0 1 0 66 0 0 8 66 0 1 8 0 0 0 0 64 0 0 0 2 0 0 8 64 0 0 8 64 0 0 0 0 0 1 0 64 0 1 8 66 0 1 8 66 0 1 0 2 0 0 8 66 0 1 0 64 0 0 0 0 0 0 0 66 0 1 8 2 0 0 0 2 0 0 0 66 0 1 8 0 0 0 8 0 0 1 0 66 0 1 0 0 0 0 0 2 0 0 0 64 0 0 8 2 0 1 0 66 0 1 8 64 0 1 0 2 0 0 0 64 0 0 8 66 0 1 8 2 0 1 8 64 0 1 0 0 0 0 0 2 0 0 8 66 0 1 8 66 0 1 8 0 0 0 0 66 0 1 8 66 0 0 8 2 0 0 0 0 0 0 8 64 0 0 0 66 0 1 8 0 0 1 0 2 0 1 0 64 0 0 8 0 0 0 0 0 0 0 8 64 0 1 8 2 0 1 0 64 8 2 0 0 0 2 2 8 0 0 0 0 8 0 2 8 0 2 0 8 0 0 0 0 8 2 2 0 0 2 0 8 8 0 2 0 8 0 0 8 8 0 0 8 0 0 2 0 8 2 2 8 8 0 2 0 0 0 2 8 8 2 0 0 0 0 0 8 8 0 0 0 0 2 2 8 0 2 0 0 0 2 2 0 0 0 2 8 8 0 2 8 8 2 2 0 8 2 0 8 0 2 2 0 0 0 2 0 8 2 0 8 8 0 0 0 8 2 2 8 0 2 0 0 0 0 0 8 0 2 2 8 0 0 0 8 8 0 2 0 8 2 0 0 0 0 2 0 0 2 2 8 0 2 0 8 0 0 0 0 0 2 0 0 8 0 2 0 8 2 2 8 0 2 0 8 8 0 0 8 0 2 0 0 0 0 0 0 8 0 2 8 8 2 0 8 0 0 2 0 0 0 0 8 8 2 2 8 8 0 0 0 8 2 2 0 0 2 2 0 8 0 0 8 0 0 2 8 8 2 0 8 8 2 0 0 0 0 2 8 8 2 2 0 8 0 0 0 8 0 2 8 0 2 2 0 0 4 1 1 0 0 0 0 0 0 1 0 4 4 1 1 4 0 1 1 4 4 1 0 4 0 0 0 0 0 1 0 0 4 0 0 0 4 1 1 4 4 1 1 0 4 0 0 4 4 0 1 4 0 1 1 0 0 0 1 4 0 0 0 4 4 0 0 0 4 0 1 0 4 0 1 0 4 1 0 0 4 1 0 0 0 1 1 0 0 1 1 4 4 0 1 4 0 1 0 4 0 0 1 4 0 0 1 4 0 1 0 0 0 0 0 4 4 0 0 4 4 1 0 0 0 0 1 0 0 1 0 4 4 1 1 4 0 0 0 0 0 1 1 0 4 1 1 0 0 0 1 0 0 0 1 0 4 0 0 4 0 1 1 0 0 1 0 0 4 1 0 4 0 0 1 0 4 0 0 4 0 0 0 4 4 0 1 4 4 1 0 4 4 1 1 4 0 1 0 0 0 1 1 4 4 0 1 4 0 0 1 4 4 0 0 4 4 1 0 0 4 1 1 4 4 0 0 0 4 0 1 0 4 0 1 0 0 0 0 4 0 1 0 0 4 1 0 0 0 0 0 4 0 1 1

@data_4:
;pos=2496
    u8[24]= 143 225 19 59 80 227 84 7 51 170 246 189 170 76 126 106 188 145 239 185 250 241 255 126

@dummy_4:
    u8[63016]= 0 ;2520

;end of data pos=65536