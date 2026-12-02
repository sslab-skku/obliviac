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


@func_0:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 96                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 352                                                                                                                                                                          ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 92 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 88 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 84 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 336                                                                                                                                                                          ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 80 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                        ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 80                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1634760805                                                                                                                                                           ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 76 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 857760878                                                                                                                                                            ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 56 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 2036477234                                                                                                                                                           ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 36 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1797285236                                                                                                                                                           ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_1                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 76 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        CALL @func_1                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 56 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 8                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        CALL @func_1                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 36 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 12                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        CALL @func_1                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 16 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                    ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 72 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 68 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 64 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 60 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 32 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 20                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 28 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 24 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 84                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 28                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 20 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 88                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 52 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 88                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 48 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 88                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 44 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 88                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CALL @func_1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 40 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 20                                                                                                                                                                           ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 12                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                     ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        GT_S                                                                                                                                                                           ; stack_depth = 1
        JZ .if_1_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 76                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 28                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 60                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 60 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 60                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 76                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 44                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 44 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 44                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 60                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 28                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 28                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 44                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 76                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 76 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 56                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 72                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 40                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 40 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 40                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 56                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 40                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 72                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 72 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 72                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 56                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 56 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 36                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 52                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 20                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 36                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 68                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 68 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 68                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 52                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 52 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 52                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 68                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 36                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 36 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 32                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 64                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 64 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 64                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 48                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 48 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 48                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 64                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 32                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 32 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 32                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 48                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 76                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 64                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 72                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 72 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 72                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 76                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 68                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 68 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 68                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 72                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 64                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 64 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 64                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 68                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 76                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 76 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 56                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 60                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 52                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 52 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 52                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 56                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 48                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 48 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 48                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 52                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 60                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 60 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 60                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 48                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 56                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 56 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 36                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 40                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 32                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 32 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 32                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 36                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 44                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 44 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 44                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 32                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 40                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 40 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 40                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 44                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 36                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 36 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 28                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 28                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 9                                                                                                                                                                    ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 28                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 20                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            CALL @func_2                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 12                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SUB                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_1_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_1_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 76                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 56                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 36                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 52                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 20                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 48                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 24                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 44                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 28                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 40                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                         ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 96                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_1:
    CONST 0 ; 0/3 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/3 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/3 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $2 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $2 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 2
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 1                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 2                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 3                                                                                                                                                                            ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                           ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_SET $2 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 1 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $2 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_SET $2 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 2 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $2 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_SET $2 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 3 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $2 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_2:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 2
    CONST 32                                                                                                                                                                           ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST 8                                                                                                                                                                            ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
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
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    CONST 1                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    CONST 2                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 4
    CONST 3                                                                                                                                                                            ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                           ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 1 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 2 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                          ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 3 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                          ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@entry:
    CONST 384                                                                                                                                                                          ; stack_depth = 1
    CONST 256                                                                                                                                                                          ; stack_depth = 2
    CALL @func_0                                                                                                                                                                       ; stack_depth = 2
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CONST -1                                                                                                                                                                       ; stack_depth = 1
        JMP .if_0_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_0_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST -3                                                                                                                                                                       ; stack_depth = 1
        CONST 1234567789                                                                                                                                                               ; stack_depth = 2
        CONST 320                                                                                                                                                                      ; stack_depth = 3
        CONST 288                                                                                                                                                                      ; stack_depth = 4
        CALL @func_0                                                                                                                                                                   ; stack_depth = 4
        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                        ; stack_depth = 3
        CALL @select                                                                                                                                                                   ; stack_depth = 3
        SEEK_SP -2 ; Adjust stack after select                                                                                                                                         ; stack_depth = 1
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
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
@__errno_location:
    CONST 416                                                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 4528

@global_1:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[248]= 0

@data_0:
;pos=256
    u8[96]= 74 93 157 91 164 206 45 225 114 142 59 244 128 53 15 37 224 126 33 201 71 209 158 51 118 240 155 60 30 22 23 66 27 39 85 100 115 233 133 212 98 205 81 25 122 154 70 199 96 9 84 158 172 100 116 242 6 196 238 8 68 246 131 137 105 105 110 233 85 182 43 115 205 98 189 168 117 252 115 214 101 120 112 97 110 100 32 51 50 45 98 121 116 101 32 107

@dummy_1:
    u8[65184]= 0 ;352

;end of data pos=65536
