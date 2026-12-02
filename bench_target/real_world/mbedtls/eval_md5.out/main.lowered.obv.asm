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
        .call_block_1_start:                                                                                                                                                           ; stack_depth = 0
            LOCAL_GET -1                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JIF .call_block_0_end                                                                                                                                                      ; stack_depth = 0
            LOCAL_GET -1                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JIF .call_block_1_end                                                                                                                                                      ; stack_depth = 0
            EXIT ; No Matching Call Index in Table                                                                                                                                     ; stack_depth = 0
        .call_block_1_end:                                                                                                                                                             ; stack_depth = 0
        SEEK_SP -1                                                                                                                                                                    ; stack_depth = -1
        CALL @func_3                                                                                                                                                                  ; stack_depth = -1
        RET                                                                                                                                                                           ; stack_depth = -1
    .call_block_0_end:                                                                                                                                                                ; stack_depth = -1
    SEEK_SP -1                                                                                                                                                                        ; stack_depth = -2
    EXIT ; No Matching Call Index in Table                                                                                                                                            ; stack_depth = -2
                                                                                                                                                                                      ; stack_depth = -2
                                                                                                                                                                                      ; stack_depth = -2
@entry:
    CONST 0 ; 0/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 6/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 7/8 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    GT_S                                                                                                                                                                               ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST 96                                                                                                                                                                   ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $7 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $7 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            CONST 88                                                                                                                                                                   ; stack_depth = 3
            CALL @func_3                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                    ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 1
            CONST 24                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            CONST -1732584194                                                                                                                                                          ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 271733878                                                                                                                                                            ; stack_depth = 2
            LOCAL_SET $7 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $7 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            CONST 1732584193                                                                                                                                                           ; stack_depth = 2
            LOCAL_SET $7 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $7 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST -271733879                                                                                                                                                           ; stack_depth = 2
            LOCAL_SET $7 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $7 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            LOCAL_SET $7 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $7 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 80                                                                                                                                                                   ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            .block_0_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                .block_1_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 80                                                                                                                                                           ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    CONST 3                                                                                                                                                            ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    EQ                                                                                                                                                                 ; stack_depth = 1
                    JZ .if_1_else ; label = @5                                                                                                                                         ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 3                                                                                                                                                        ; stack_depth = 2
                        AND                                                                                                                                                            ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .block_1_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                        .loop_1_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                   ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            CONST 3                                                                                                                                                    ; stack_depth = 2
                            AND                                                                                                                                                        ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            EQ                                                                                                                                                         ; stack_depth = 1
                            JIF .block_1_end ; relative depth = 2 entry depth = 0                                                                                                      ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 2
                            LT_U                                                                                                                                                       ; stack_depth = 1
                            JIF .loop_1_start ; relative depth = 0 entry depth = 0                                                                                                     ; stack_depth = 0
                        .loop_1_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        JMP .block_1_end ; relative depth = 1 entry depth = 0                                                                                                          ; stack_depth = 0
                    .if_1_else: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    .if_1_end: ; label = @4 entry depth = 0                                                                                                                            ; stack_depth = 0
                    .block_2_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        LT_U                                                                                                                                                           ; stack_depth = 1
                        JIF .block_2_end ; relative depth = 0 entry depth = 0                                                                                                          ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        SUB                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $4                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        LT_U                                                                                                                                                           ; stack_depth = 1
                        JIF .block_2_end ; relative depth = 0 entry depth = 0                                                                                                          ; stack_depth = 0
                        .loop_2_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                   ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 1                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                   ; stack_depth = 2
                            LOCAL_SET $7 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 1 ; Push offset                                                                                                                                      ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $7 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                   ; stack_depth = 2
                            LOCAL_SET $7 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 2 ; Push offset                                                                                                                                      ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $7 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 3                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                   ; stack_depth = 2
                            LOCAL_SET $7 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 3 ; Push offset                                                                                                                                      ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $7 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $4                                                                                                                                               ; stack_depth = 2
                            LE_U                                                                                                                                                       ; stack_depth = 1
                            JIF .loop_2_start ; relative depth = 0 entry depth = 0                                                                                                     ; stack_depth = 0
                        .loop_2_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        JMP .block_0_end ; relative depth = 2 entry depth = 0                                                                                                          ; stack_depth = 0
                    .block_2_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 0
                    JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                              ; stack_depth = 0
                .block_1_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
                .block_3_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                    CONST -4                                                                                                                                                           ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 1
                    CONST 64                                                                                                                                                           ; stack_depth = 2
                    LT_U                                                                                                                                                               ; stack_depth = 1
                    JIF .block_3_end ; relative depth = 0 entry depth = 0                                                                                                              ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    CONST -64                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $6                                                                                                                                                       ; stack_depth = 2
                    GT_U                                                                                                                                                               ; stack_depth = 1
                    JIF .block_3_end ; relative depth = 0 entry depth = 0                                                                                                              ; stack_depth = 0
                    .loop_3_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                      ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                     ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 4                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                      ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 4 ; Push offset                                                                                                                                          ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                     ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 8                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                      ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 8 ; Push offset                                                                                                                                          ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                     ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 12                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 12 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 16                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 16 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 20                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 20 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 24                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 24 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 28                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 28 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 32                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 32 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 36                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 36 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 40                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 40 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 44                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 44 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 48                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 48 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 52                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 52 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 56                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 56 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 60                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                     ; stack_depth = 2
                        LOCAL_SET $7 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 60 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $7 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                    ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        CONST -64                                                                                                                                                      ; stack_depth = 2
                        SUB                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST -64                                                                                                                                                      ; stack_depth = 2
                        SUB                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $6                                                                                                                                                   ; stack_depth = 2
                        LE_U                                                                                                                                                           ; stack_depth = 1
                        JIF .loop_3_start ; relative depth = 0 entry depth = 0                                                                                                         ; stack_depth = 0
                    .loop_3_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                .block_3_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $4                                                                                                                                                           ; stack_depth = 2
                GE_U                                                                                                                                                                   ; stack_depth = 1
                JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                  ; stack_depth = 0
                .loop_4_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    LT_U                                                                                                                                                               ; stack_depth = 1
                    JIF .loop_4_start ; relative depth = 0 entry depth = 0                                                                                                             ; stack_depth = 0
                .loop_4_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
            .block_0_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            LT_U                                                                                                                                                                       ; stack_depth = 1
            JZ .if_2_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                .loop_5_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    NE                                                                                                                                                                 ; stack_depth = 1
                    JIF .loop_5_start ; relative depth = 0 entry depth = 0                                                                                                             ; stack_depth = 0
                .loop_5_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
            .if_2_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_2_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 24                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            CONST 63                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            CONST 128                                                                                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $4                                                                                                                                                               ; stack_depth = 0
            .block_4_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 55                                                                                                                                                               ; stack_depth = 2
                LE_U                                                                                                                                                                   ; stack_depth = 1
                JZ .if_3_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    CONST 24                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    CONST 55                                                                                                                                                           ; stack_depth = 3
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    CALL @func_3                                                                                                                                                       ; stack_depth = 3
                    SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                                            ; stack_depth = 1
                    SEEK_SP -1 ; DROP                                                                                                                                                  ; stack_depth = 0
                    JMP .block_4_end ; relative depth = 1 entry depth = 0                                                                                                              ; stack_depth = 0
                .if_3_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_3_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $4                                                                                                                                                           ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                CONST 24                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 3
                CONST 63                                                                                                                                                               ; stack_depth = 4
                XOR                                                                                                                                                                    ; stack_depth = 3
                CALL @func_3                                                                                                                                                           ; stack_depth = 3
                SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                ; stack_depth = 1
                SEEK_SP -1 ; DROP                                                                                                                                                      ; stack_depth = 0
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CALL @func_1                                                                                                                                                           ; stack_depth = 2
                SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 48                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 40                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 32                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 24                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 8                                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $7 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $7 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 1
                LOCAL_SET $1                                                                                                                                                           ; stack_depth = 0
            .block_4_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 83                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 21                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 82                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 81                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 5                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 80                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 3                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 87                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            CONST 21                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 86                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 13                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 85                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 5                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 84                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 3                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 29                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CALL @func_1                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            CONST 128                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 129                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 130                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 10                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 131                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 11                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 132                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 12                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 133                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 134                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 14                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 135                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 136                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 137                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 138                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 18                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 139                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 19                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 140                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 20                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 141                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 142                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 22                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 143                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 23                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            CONST 88                                                                                                                                                                   ; stack_depth = 3
            CONST 64                                                                                                                                                                   ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 4
            CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 1, table_index: 0 }                                                                                 ; stack_depth = 4
            SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                    ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 1
            CONST 96                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $7 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $7 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            GT_S                                                                                                                                                                       ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            JIF .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                                     ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_1:
    CONST 0 ; 0/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/29 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 12/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 13/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 14/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 15/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 16/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 17/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 18/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 19/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 20/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 21/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 22/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 23/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 24/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 25/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 26/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 27/29 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 28/29 local                                                                                                                                                              ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 80                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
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
    LOCAL_TEE $6                                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 4, memory: 0 }                                                                                                           ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 5                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 5, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 6                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 6, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 7                                                                                                                                                                            ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 7, memory: 0 }                                                                                                           ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $7                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 4 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 8, memory: 0 }                                                                                                           ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 9                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 9, memory: 0 }                                                                                                           ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 10                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 10, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 11                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 11, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $8                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 12                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 12, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 13                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 13, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 14                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 14, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 15                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 15, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $9                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 16, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 17                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 17, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 18                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 18, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 19                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 19, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $10                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 16 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 20                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 20, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 21                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 21, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 22                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 22, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 23                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 23, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $11                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 20 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 24, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 25                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 25, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 26                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 26, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 27                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 27, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $12                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 24 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 28                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 28, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 29                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 29, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 30                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 30, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 31                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 31, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $13                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 28 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 32                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 32, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 33                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 33, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 34                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 34, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 35                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 35, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $14                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 32 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 32, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 36                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 36, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 37                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 37, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 38                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 38, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 39                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 39, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $15                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 36 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 40                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 40, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 41                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 41, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 42                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 42, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 43                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 43, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $16                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 40 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 40, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 44                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 44, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 45                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 45, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 46                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 46, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 47                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 47, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $17                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 44 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 48                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 48, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 49                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 49, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 50                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 50, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 51                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 51, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $18                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 48 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 48, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 52                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 52, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 53                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 53, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 54                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 54, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 55                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 55, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $19                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 52 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 56                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 56, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 57                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 57, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 58                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 58, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 59                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 59, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $20                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 56 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 60                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 60, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 61                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 61, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 62                                                                                                                                                                           ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 62, memory: 0 }                                                                                                          ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 63                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 63, memory: 0 }                                                                                                          ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_TEE $21                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 60 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $19                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $15                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $11                                                                                                                                                                      ; stack_depth = 3
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $18                                                                                                                                                                      ; stack_depth = 5
    LOCAL_GET $14                                                                                                                                                                      ; stack_depth = 6
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 7
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 9
    CONST 8                                                                                                                                                                           ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 9
    LOCAL_TEE $24                                                                                                                                                                      ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 9
    CONST 12                                                                                                                                                                          ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    LOCAL_TEE $25                                                                                                                                                                      ; stack_depth = 9
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 9
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 9
    LOCAL_GET $-2                                                                                                                                                                     ; stack_depth = 10
    CONST 20                                                                                                                                                                          ; stack_depth = 11
    ADD                                                                                                                                                                               ; stack_depth = 10
    LOCAL_TEE $26                                                                                                                                                                     ; stack_depth = 10
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 10
    LOCAL_TEE $23                                                                                                                                                                     ; stack_depth = 10
    LOCAL_GET $-2                                                                                                                                                                     ; stack_depth = 11
    CONST 16                                                                                                                                                                          ; stack_depth = 12
    ADD                                                                                                                                                                               ; stack_depth = 11
    LOCAL_TEE $27                                                                                                                                                                     ; stack_depth = 11
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 11
    LOCAL_TEE $22                                                                                                                                                                     ; stack_depth = 11
    XOR                                                                                                                                                                               ; stack_depth = 10
    AND                                                                                                                                                                                ; stack_depth = 9
    LOCAL_GET $23                                                                                                                                                                     ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    CONST 680876936                                                                                                                                                                    ; stack_depth = 9
    SUB                                                                                                                                                                                ; stack_depth = 8
    CONST 7                                                                                                                                                                            ; stack_depth = 9
    CALL @func_15                                                                                                                                                                      ; stack_depth = 9
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 8
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 8
    LOCAL_GET $9                                                                                                                                                                       ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $8                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $22                                                                                                                                                                     ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    LOCAL_GET $7                                                                                                                                                                      ; stack_depth = 10
    LOCAL_GET $23                                                                                                                                                                     ; stack_depth = 11
    ADD                                                                                                                                                                               ; stack_depth = 10
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 11
    LOCAL_GET $-1                                                                                                                                                                     ; stack_depth = 12
    LOCAL_GET $22                                                                                                                                                                     ; stack_depth = 13
    XOR                                                                                                                                                                               ; stack_depth = 12
    AND                                                                                                                                                                               ; stack_depth = 11
    LOCAL_GET $22                                                                                                                                                                     ; stack_depth = 12
    XOR                                                                                                                                                                               ; stack_depth = 11
    ADD                                                                                                                                                                               ; stack_depth = 10
    CONST 389564586                                                                                                                                                                   ; stack_depth = 11
    SUB                                                                                                                                                                               ; stack_depth = 10
    CONST 12                                                                                                                                                                          ; stack_depth = 11
    CALL @func_15                                                                                                                                                                     ; stack_depth = 11
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                           ; stack_depth = 10
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 11
    ADD                                                                                                                                                                               ; stack_depth = 10
    LOCAL_TEE $0                                                                                                                                                                      ; stack_depth = 10
    LOCAL_GET $-1                                                                                                                                                                     ; stack_depth = 11
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 12
    XOR                                                                                                                                                                               ; stack_depth = 11
    AND                                                                                                                                                                               ; stack_depth = 10
    LOCAL_GET $-1                                                                                                                                                                     ; stack_depth = 11
    XOR                                                                                                                                                                               ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    CONST 606105819                                                                                                                                                                   ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    CONST 17                                                                                                                                                                          ; stack_depth = 10
    CALL @func_15                                                                                                                                                                     ; stack_depth = 10
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 9
    LOCAL_GET $0                                                                                                                                                                      ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $0                                                                                                                                                                      ; stack_depth = 10
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 11
    XOR                                                                                                                                                                               ; stack_depth = 10
    AND                                                                                                                                                                                ; stack_depth = 9
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    CONST 1044525330                                                                                                                                                                   ; stack_depth = 9
    SUB                                                                                                                                                                                ; stack_depth = 8
    CONST 22                                                                                                                                                                           ; stack_depth = 9
    CALL @func_15                                                                                                                                                                      ; stack_depth = 9
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 8
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $2                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    AND                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 176418897                                                                                                                                                                    ; stack_depth = 8
    SUB                                                                                                                                                                                ; stack_depth = 7
    CONST 7                                                                                                                                                                            ; stack_depth = 8
    CALL @func_15                                                                                                                                                                      ; stack_depth = 8
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 7
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $13                                                                                                                                                                      ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $12                                                                                                                                                                      ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $11                                                                                                                                                                     ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    LOCAL_GET $3                                                                                                                                                                      ; stack_depth = 10
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 11
    LOCAL_GET $2                                                                                                                                                                      ; stack_depth = 12
    XOR                                                                                                                                                                               ; stack_depth = 11
    AND                                                                                                                                                                               ; stack_depth = 10
    LOCAL_GET $2                                                                                                                                                                      ; stack_depth = 11
    XOR                                                                                                                                                                               ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    CONST 1200080426                                                                                                                                                                  ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    CONST 12                                                                                                                                                                          ; stack_depth = 10
    CALL @func_15                                                                                                                                                                     ; stack_depth = 10
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 9
    LOCAL_GET $3                                                                                                                                                                      ; stack_depth = 10
    ADD                                                                                                                                                                                ; stack_depth = 9
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 10
    LOCAL_GET $3                                                                                                                                                                      ; stack_depth = 11
    XOR                                                                                                                                                                               ; stack_depth = 10
    AND                                                                                                                                                                                ; stack_depth = 9
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    CONST 1473231341                                                                                                                                                                   ; stack_depth = 9
    SUB                                                                                                                                                                                ; stack_depth = 8
    CONST 17                                                                                                                                                                           ; stack_depth = 9
    CALL @func_15                                                                                                                                                                      ; stack_depth = 9
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $3                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    AND                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 45705983                                                                                                                                                                     ; stack_depth = 8
    SUB                                                                                                                                                                                ; stack_depth = 7
    CONST 22                                                                                                                                                                           ; stack_depth = 8
    CALL @func_15                                                                                                                                                                      ; stack_depth = 8
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 7
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    AND                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 1770035416                                                                                                                                                                   ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 7                                                                                                                                                                            ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $17                                                                                                                                                                      ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $16                                                                                                                                                                      ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $15                                                                                                                                                                      ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 10
    LOCAL_GET $2                                                                                                                                                                      ; stack_depth = 11
    XOR                                                                                                                                                                               ; stack_depth = 10
    AND                                                                                                                                                                                ; stack_depth = 9
    LOCAL_GET $1                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    CONST 1958414417                                                                                                                                                                   ; stack_depth = 9
    SUB                                                                                                                                                                                ; stack_depth = 8
    CONST 12                                                                                                                                                                           ; stack_depth = 9
    CALL @func_15                                                                                                                                                                      ; stack_depth = 9
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 8
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 9
    ADD                                                                                                                                                                                ; stack_depth = 8
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $3                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    AND                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 42063                                                                                                                                                                        ; stack_depth = 8
    SUB                                                                                                                                                                                ; stack_depth = 7
    CONST 17                                                                                                                                                                           ; stack_depth = 8
    CALL @func_15                                                                                                                                                                      ; stack_depth = 8
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 7
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    AND                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 1990404162                                                                                                                                                                   ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 22                                                                                                                                                                           ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 1804603682                                                                                                                                                                   ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 7                                                                                                                                                                            ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $21                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $20                                                                                                                                                                      ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $19                                                                                                                                                                      ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    LOCAL_GET $2                                                                                                                                                                      ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    AND                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 40341101                                                                                                                                                                     ; stack_depth = 8
    SUB                                                                                                                                                                                ; stack_depth = 7
    CONST 12                                                                                                                                                                           ; stack_depth = 8
    CALL @func_15                                                                                                                                                                      ; stack_depth = 8
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 7
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $5                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    AND                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 1502002290                                                                                                                                                                   ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 17                                                                                                                                                                           ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 1236535329                                                                                                                                                                   ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 22                                                                                                                                                                           ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 165796510                                                                                                                                                                    ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 5                                                                                                                                                                            ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $17                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $12                                                                                                                                                                      ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 8
    AND                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 1069501632                                                                                                                                                                   ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 9                                                                                                                                                                            ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 643717713                                                                                                                                                                    ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 14                                                                                                                                                                           ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 373897302                                                                                                                                                                    ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 20                                                                                                                                                                           ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 701558691                                                                                                                                                                    ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    CONST 5                                                                                                                                                                            ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $21                                                                                                                                                                      ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $16                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    AND                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 38016083                                                                                                                                                                     ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 9                                                                                                                                                                            ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 660478335                                                                                                                                                                    ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 14                                                                                                                                                                           ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 405537848                                                                                                                                                                    ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    CONST 20                                                                                                                                                                           ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 568446438                                                                                                                                                                    ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 5                                                                                                                                                                            ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $14                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $9                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $20                                                                                                                                                                      ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 1019803690                                                                                                                                                                   ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 9                                                                                                                                                                            ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 187363961                                                                                                                                                                    ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    CONST 14                                                                                                                                                                           ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 1163531501                                                                                                                                                                   ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 20                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 1444681467                                                                                                                                                                   ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST 5                                                                                                                                                                            ; stack_depth = 2
    CALL @func_15                                                                                                                                                                      ; stack_depth = 2
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $13                                                                                                                                                                      ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $8                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 51403784                                                                                                                                                                     ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 9                                                                                                                                                                            ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 1735328473                                                                                                                                                                   ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 14                                                                                                                                                                           ; stack_depth = 2
    CALL @func_15                                                                                                                                                                      ; stack_depth = 2
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $5                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $9                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $13                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $17                                                                                                                                                                      ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $14                                                                                                                                                                      ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $11                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $18                                                                                                                                                                      ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 9
    AND                                                                                                                                                                                ; stack_depth = 8
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 1926607734                                                                                                                                                                   ; stack_depth = 8
    SUB                                                                                                                                                                                ; stack_depth = 7
    CONST 20                                                                                                                                                                           ; stack_depth = 8
    CALL @func_15                                                                                                                                                                      ; stack_depth = 8
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 7
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 378558                                                                                                                                                                       ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 4                                                                                                                                                                            ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 2022574463                                                                                                                                                                   ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 11                                                                                                                                                                           ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 1839030562                                                                                                                                                                   ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $20                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 35309556                                                                                                                                                                     ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 23                                                                                                                                                                           ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 1530992060                                                                                                                                                                   ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 4                                                                                                                                                                            ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 1272893353                                                                                                                                                                   ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 11                                                                                                                                                                           ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 155497632                                                                                                                                                                    ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $19                                                                                                                                                                      ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $16                                                                                                                                                                      ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 1094730640                                                                                                                                                                   ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 23                                                                                                                                                                           ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 681279174                                                                                                                                                                    ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 4                                                                                                                                                                            ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 358537222                                                                                                                                                                    ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 11                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 722521979                                                                                                                                                                    ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    CALL @func_15                                                                                                                                                                      ; stack_depth = 2
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $15                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $12                                                                                                                                                                      ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 76029189                                                                                                                                                                     ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 23                                                                                                                                                                           ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 640364487                                                                                                                                                                    ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $5                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $8                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $6                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $21                                                                                                                                                                      ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $18                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 421815835                                                                                                                                                                    ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 11                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 530742520                                                                                                                                                                    ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    CALL @func_15                                                                                                                                                                      ; stack_depth = 2
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $14                                                                                                                                                                      ; stack_depth = 3
    LOCAL_GET $18                                                                                                                                                                      ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 995338651                                                                                                                                                                    ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 23                                                                                                                                                                           ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    CONST -1                                                                                                                                                                           ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    OR                                                                                                                                                                                 ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 198630844                                                                                                                                                                    ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 6                                                                                                                                                                            ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $11                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $20                                                                                                                                                                      ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $13                                                                                                                                                                      ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 8
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 9
    CONST -1                                                                                                                                                                          ; stack_depth = 10
    XOR                                                                                                                                                                                ; stack_depth = 9
    OR                                                                                                                                                                                 ; stack_depth = 8
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 1126891415                                                                                                                                                                   ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    CONST 10                                                                                                                                                                           ; stack_depth = 8
    CALL @func_15                                                                                                                                                                      ; stack_depth = 8
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 7
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 8
    ADD                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    CONST -1                                                                                                                                                                           ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    OR                                                                                                                                                                                 ; stack_depth = 7
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 1416354905                                                                                                                                                                   ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 15                                                                                                                                                                           ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    CONST -1                                                                                                                                                                           ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    OR                                                                                                                                                                                 ; stack_depth = 6
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 57434055                                                                                                                                                                     ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 21                                                                                                                                                                           ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    CONST -1                                                                                                                                                                           ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    OR                                                                                                                                                                                 ; stack_depth = 5
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 1700485571                                                                                                                                                                   ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 6                                                                                                                                                                            ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $16                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $9                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 8
    CONST -1                                                                                                                                                                           ; stack_depth = 9
    XOR                                                                                                                                                                                ; stack_depth = 8
    OR                                                                                                                                                                                 ; stack_depth = 7
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 1894986606                                                                                                                                                                   ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 10                                                                                                                                                                           ; stack_depth = 7
    CALL @func_15                                                                                                                                                                      ; stack_depth = 7
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    CONST -1                                                                                                                                                                           ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    OR                                                                                                                                                                                 ; stack_depth = 6
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 1051523                                                                                                                                                                      ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 15                                                                                                                                                                           ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    CONST -1                                                                                                                                                                           ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    OR                                                                                                                                                                                 ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 2054922799                                                                                                                                                                   ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 21                                                                                                                                                                           ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    CONST -1                                                                                                                                                                           ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    OR                                                                                                                                                                                 ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 1873313359                                                                                                                                                                   ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 6                                                                                                                                                                            ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $19                                                                                                                                                                      ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $12                                                                                                                                                                      ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $21                                                                                                                                                                      ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    CONST -1                                                                                                                                                                           ; stack_depth = 8
    XOR                                                                                                                                                                                ; stack_depth = 7
    OR                                                                                                                                                                                 ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 30611744                                                                                                                                                                     ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    CONST 10                                                                                                                                                                           ; stack_depth = 6
    CALL @func_15                                                                                                                                                                      ; stack_depth = 6
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 6
    CONST -1                                                                                                                                                                           ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    OR                                                                                                                                                                                 ; stack_depth = 5
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 1560198380                                                                                                                                                                   ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    CONST 15                                                                                                                                                                           ; stack_depth = 5
    CALL @func_15                                                                                                                                                                      ; stack_depth = 5
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 5
    CONST -1                                                                                                                                                                           ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    OR                                                                                                                                                                                 ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 1309151649                                                                                                                                                                   ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 21                                                                                                                                                                           ; stack_depth = 4
    CALL @func_15                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    CONST -1                                                                                                                                                                           ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 145523070                                                                                                                                                                    ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 6                                                                                                                                                                            ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 64 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 64, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $17                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    CONST -1                                                                                                                                                                           ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 1120210379                                                                                                                                                                   ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 10                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 76 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $8                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    CONST -1                                                                                                                                                                           ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 718787259                                                                                                                                                                    ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 15                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 72 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $15                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    CONST -1                                                                                                                                                                           ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 343485551                                                                                                                                                                    ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    CONST 21                                                                                                                                                                           ; stack_depth = 3
    CALL @func_15                                                                                                                                                                      ; stack_depth = 3
    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                            ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $3                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 68 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 68, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $26                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $23                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $27                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $22                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $24                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $25                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    CONST 80                                                                                                                                                                           ; stack_depth = 3
    CONST 64                                                                                                                                                                           ; stack_depth = 4
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 4
    CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 1, table_index: 0 }                                                                                         ; stack_depth = 4
    SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                            ; stack_depth = 1
    SEEK_SP -1 ; DROP                                                                                                                                                                  ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    CONST 80                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $28 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $28 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@__errno_location:
    CONST 144                                                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_3:
    CONST 0 ; 0/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/5 local                                                                                                                                                                ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 3                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 2 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 1 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 3                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 2                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 7                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 3 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 9                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        CONST 3                                                                                                                                                                        ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        CONST 255                                                                                                                                                                      ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        CONST 16843009                                                                                                                                                                 ; stack_depth = 3
        MUL                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        CONST -4                                                                                                                                                                       ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 1
        CONST 9                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 8 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 12                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 1
        CONST 25                                                                                                                                                                       ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 24 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 20 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 16 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $4 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 12 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 16                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 20                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 24                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 28                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        CONST 24                                                                                                                                                                       ; stack_depth = 3
        OR                                                                                                                                                                             ; stack_depth = 2
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 32                                                                                                                                                                       ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        CONST 1                                                                                                                                                                        ; stack_depth = 3
        CONST 1                                                                                                                                                                        ; stack_depth = 4
        CALL @func_14                                                                                                                                                                  ; stack_depth = 4
        SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                                                        ; stack_depth = 1
        LOCAL_SET $2                                                                                                                                                                   ; stack_depth = 0
        CONST @global_6                                                                                                                                                                ; stack_depth = 1
        LOAD32 ; global.get 6                                                                                                                                                          ; stack_depth = 1
        LOCAL_SET $3                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $-2                                                                                                                                                                  ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-2                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $-1                                                                                                                                                              ; stack_depth = 1
            CONST 31                                                                                                                                                                   ; stack_depth = 2
            GT_U                                                                                                                                                                       ; stack_depth = 1
            JIF .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                                     ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_4:
    CONST 0 ; 0/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/6 local                                                                                                                                                                ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        CONST 112                                                                                                                                                                      ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 1
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        CONST 3                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        CONST -4                                                                                                                                                                       ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $2                                                                                                                                                                   ; stack_depth = 0
        .block_1_start: ; label = @2                                                                                                                                                   ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            GE_U                                                                                                                                                                       ; stack_depth = 3
            CALL @select                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -2 ; Adjust stack after select                                                                                                                                     ; stack_depth = 1
            JIF .block_1_end ; relative depth = 0 entry depth = 0                                                                                                                      ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 1 ; memory.size                                                                                                                                                      ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            GT_U                                                                                                                                                                       ; stack_depth = 1
            JIF .block_1_end ; relative depth = 0 entry depth = 0                                                                                                                      ; stack_depth = 0
            CONST 112                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 1
        .block_1_end: ; label = @1 entry depth = 0                                                                                                                                     ; stack_depth = 1
        CONST 144                                                                                                                                                                      ; stack_depth = 2
        CONST 48                                                                                                                                                                       ; stack_depth = 3
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 1
        CONST -1                                                                                                                                                                       ; stack_depth = 2
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 2
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 2
    CONST -1                                                                                                                                                                           ; stack_depth = 3
    NE                                                                                                                                                                                 ; stack_depth = 2
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        LOCAL_GET $2                                                                                                                                                                   ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 2
        CONST 16                                                                                                                                                                       ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 2
        CONST 16                                                                                                                                                                       ; stack_depth = 3
        LOCAL_SET $5 ; Pop value into temp local                                                                                                                                       ; stack_depth = 2
        CONST 12 ; Push offset                                                                                                                                                         ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $5 ; Restore Value                                                                                                                                                   ; stack_depth = 3
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                    ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 16                                                                                                                                                                       ; stack_depth = 3
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 1
        .block_2_start: ; label = @2                                                                                                                                                   ; stack_depth = 1
            .block_3_start: ; label = @3                                                                                                                                               ; stack_depth = 1
                CONST 1184                                                                                                                                                             ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_TEE $-1                                                                                                                                                          ; stack_depth = 2
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 2
                    JMP .if_1_end ; Jumping over else                                                                                                                                  ; stack_depth = 2
                .if_1_else: ; label = @4 entry depth = 1                                                                                                                               ; stack_depth = 2
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                .if_1_end: ; label = @3 entry depth = 1                                                                                                                                ; stack_depth = 2
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 3
                EQ                                                                                                                                                                     ; stack_depth = 2
                JZ .if_2_else ; label = @4                                                                                                                                             ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    CONST -2                                                                                                                                                           ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    LOCAL_SET $5 ; Pop value into temp local                                                                                                                           ; stack_depth = 2
                    CONST 8 ; Push offset                                                                                                                                              ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $5 ; Restore Value                                                                                                                                       ; stack_depth = 3
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                         ; stack_depth = 1
                    CONST -16                                                                                                                                                          ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST -2                                                                                                                                                           ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $-1                                                                                                                                                      ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    CONST 1                                                                                                                                                            ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 0                                                                                                                                                            ; stack_depth = 4
                    EQ                                                                                                                                                                 ; stack_depth = 3
                    JIF .block_3_end ; relative depth = 1 entry depth = 1                                                                                                              ; stack_depth = 2
                    SEEK_SP -1 ; DROP                                                                                                                                                  ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 3
                    CONST 8                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_SET $5 ; Pop value into temp local                                                                                                                           ; stack_depth = 2
                    CONST 8 ; Push offset                                                                                                                                              ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $5 ; Restore Value                                                                                                                                       ; stack_depth = 3
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    LOCAL_SET $5 ; Pop value into temp local                                                                                                                           ; stack_depth = 2
                    CONST 4 ; Push offset                                                                                                                                              ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $5 ; Restore Value                                                                                                                                       ; stack_depth = 3
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                         ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 3
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 1
                    JMP .block_2_end ; relative depth = 2 entry depth = 1                                                                                                              ; stack_depth = 1
                .if_2_else: ; label = @3 entry depth = 1                                                                                                                               ; stack_depth = 1
                .if_2_end: ; label = @3 entry depth = 1                                                                                                                                ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                CONST 16                                                                                                                                                               ; stack_depth = 3
                LOCAL_SET $5 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 12 ; Push offset                                                                                                                                                 ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $5 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                            ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                CONST 16                                                                                                                                                               ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $1                                                                                                                                                           ; stack_depth = 3
                LOCAL_SET $5 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 8 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $5 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 3
                LOCAL_SET $5 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $5 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 1184                                                                                                                                                             ; stack_depth = 2
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
            .block_3_end: ; label = @2 entry depth = 1                                                                                                                                 ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $-1                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 4
            SUB                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 3
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 1
        .block_2_end: ; label = @1 entry depth = 1                                                                                                                                     ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST -4                                                                                                                                                                       ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 1                                                                                                                                                                        ; stack_depth = 4
        OR                                                                                                                                                                             ; stack_depth = 3
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        .block_4_start: ; label = @2                                                                                                                                                   ; stack_depth = 2
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SUB                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 3
            CONST 127                                                                                                                                                                  ; stack_depth = 4
            LE_U                                                                                                                                                                       ; stack_depth = 3
            JZ .if_3_else ; label = @3                                                                                                                                                 ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                CONST 3                                                                                                                                                                ; stack_depth = 4
                SHR_U                                                                                                                                                                  ; stack_depth = 3
                CONST 1                                                                                                                                                                ; stack_depth = 4
                SUB                                                                                                                                                                    ; stack_depth = 3
                JMP .block_4_end ; relative depth = 1 entry depth = 2                                                                                                                  ; stack_depth = 3
            .if_3_else: ; label = @2 entry depth = 2                                                                                                                                   ; stack_depth = 3
            .if_3_end: ; label = @2 entry depth = 2                                                                                                                                    ; stack_depth = 3
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 4
            CONST 29                                                                                                                                                                   ; stack_depth = 5
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 6
            CLZ                                                                                                                                                                        ; stack_depth = 6
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 6
            SUB                                                                                                                                                                        ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            CONST 4                                                                                                                                                                    ; stack_depth = 5
            XOR                                                                                                                                                                        ; stack_depth = 4
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 5
            CONST 2                                                                                                                                                                    ; stack_depth = 6
            SHL                                                                                                                                                                        ; stack_depth = 5
            SUB                                                                                                                                                                        ; stack_depth = 4
            CONST 110                                                                                                                                                                  ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 4
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 5
            CONST 4095                                                                                                                                                                 ; stack_depth = 6
            LE_U                                                                                                                                                                       ; stack_depth = 5
            JIF .block_4_end ; relative depth = 0 entry depth = 2                                                                                                                      ; stack_depth = 4
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 3
            CONST 63                                                                                                                                                                   ; stack_depth = 4
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 5
            CONST 30                                                                                                                                                                   ; stack_depth = 6
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 7
            SUB                                                                                                                                                                        ; stack_depth = 6
            SHR_U                                                                                                                                                                      ; stack_depth = 5
            CONST 2                                                                                                                                                                    ; stack_depth = 6
            XOR                                                                                                                                                                        ; stack_depth = 5
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 6
            CONST 1                                                                                                                                                                    ; stack_depth = 7
            SHL                                                                                                                                                                        ; stack_depth = 6
            SUB                                                                                                                                                                        ; stack_depth = 5
            CONST 71                                                                                                                                                                   ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 5
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 6
            CONST 63                                                                                                                                                                   ; stack_depth = 7
            GE_U                                                                                                                                                                       ; stack_depth = 6
            CALL @select                                                                                                                                                               ; stack_depth = 6
            SEEK_SP -2 ; Adjust stack after select                                                                                                                                     ; stack_depth = 4
        .block_4_end: ; label = @1 entry depth = 2                                                                                                                                     ; stack_depth = 4
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 4
        CONST 4                                                                                                                                                                        ; stack_depth = 5
        SHL                                                                                                                                                                            ; stack_depth = 4
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 4
        CONST 160                                                                                                                                                                      ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOCAL_SET $5 ; Pop value into temp local                                                                                                                                       ; stack_depth = 3
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOCAL_GET $5 ; Restore Value                                                                                                                                                   ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 3
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 4
        CONST 168                                                                                                                                                                      ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 4
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 4
        LOCAL_SET $5 ; Pop value into temp local                                                                                                                                       ; stack_depth = 3
        CONST 8 ; Push offset                                                                                                                                                          ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOCAL_GET $5 ; Restore Value                                                                                                                                                   ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 3
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 3
        CONST 8                                                                                                                                                                        ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                      ; stack_depth = 3
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 4
        LOCAL_SET $5 ; Pop value into temp local                                                                                                                                       ; stack_depth = 3
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOCAL_GET $5 ; Restore Value                                                                                                                                                   ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 1192                                                                                                                                                                     ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 3
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 2
        CONST 1196                                                                                                                                                                     ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 3
        LOCAL_SET $3                                                                                                                                                                   ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 31                                                                                                                                                                       ; stack_depth = 4
        AND                                                                                                                                                                            ; stack_depth = 3
        LOCAL_SET $4                                                                                                                                                                   ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 63                                                                                                                                                                       ; stack_depth = 4
        AND                                                                                                                                                                            ; stack_depth = 3
        CONST 32                                                                                                                                                                       ; stack_depth = 4
        GE_U                                                                                                                                                                           ; stack_depth = 3
        JZ .if_4_else ; label = @2                                                                                                                                                     ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 0                                                                                                                                                                    ; stack_depth = 3
            JMP .if_4_end ; Jumping over else                                                                                                                                          ; stack_depth = 3
        .if_4_else: ; label = @2 entry depth = 2                                                                                                                                       ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SUB                                                                                                                                                                        ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            CONST 32                                                                                                                                                                   ; stack_depth = 5
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 6
            SUB                                                                                                                                                                        ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
        .if_4_end: ; label = @1 entry depth = 2                                                                                                                                        ; stack_depth = 3
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 1192                                                                                                                                                                     ; stack_depth = 3
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        OR                                                                                                                                                                             ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 1196                                                                                                                                                                     ; stack_depth = 3
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 4
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 5
        OR                                                                                                                                                                             ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 0                                                                                                                                                                        ; stack_depth = 3
        JMP .if_0_end ; Jumping over else                                                                                                                                              ; stack_depth = 3
    .if_0_else: ; label = @1 entry depth = 1                                                                                                                                           ; stack_depth = 3
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
    .if_0_end: ; label = @0 entry depth = 1                                                                                                                                            ; stack_depth = 2
    SEEK_SP -1 ; DROP                                                                                                                                                                  ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    CONST -1                                                                                                                                                                           ; stack_depth = 3
    NE                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 1
    RET                                                                                                                                                                                ; stack_depth = 1
     ; Should have returned                                                                                                                                                            ; stack_depth = 1
@func_5:
    CONST 0 ; 0/4 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/4 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/4 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/4 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 1                                                                                                                                                                            ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 4                                                                                                                                                                            ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    LE_U                                                                                                                                                                               ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                      ; stack_depth = 1
        LOCAL_TEE $2                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 2
        CONST 8                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $3 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 8 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $3 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                      ; stack_depth = 1
        LOCAL_GET $2                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $3 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $3 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JZ .if_1_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SUB                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            CONST -2                                                                                                                                                                   ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            SUB                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST -4                                                                                                                                                                   ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $-3                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            SUB                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $-2                                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
        .if_1_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_1_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        .block_0_start: ; label = @2                                                                                                                                                   ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            GE_U                                                                                                                                                                       ; stack_depth = 1
            JZ .if_2_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $-3                                                                                                                                                          ; stack_depth = 1
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                CONST 8                                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $2                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 2
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
                CONST 8                                                                                                                                                                ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
                LOCAL_TEE $-2                                                                                                                                                          ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 1
                CONST -4                                                                                                                                                               ; stack_depth = 2
                AND                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                CONST 4                                                                                                                                                                ; stack_depth = 2
                SUB                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 2
                CONST 1                                                                                                                                                                ; stack_depth = 3
                OR                                                                                                                                                                     ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                .block_1_start: ; label = @4                                                                                                                                           ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $-2                                                                                                                                                      ; stack_depth = 2
                    CONST 127                                                                                                                                                          ; stack_depth = 3
                    LE_U                                                                                                                                                               ; stack_depth = 2
                    JZ .if_3_else ; label = @5                                                                                                                                         ; stack_depth = 1
                        LOCAL_GET $-2                                                                                                                                                  ; stack_depth = 2
                        CONST 3                                                                                                                                                        ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        JMP .block_1_end ; relative depth = 1 entry depth = 1                                                                                                          ; stack_depth = 2
                    .if_3_else: ; label = @4 entry depth = 1                                                                                                                           ; stack_depth = 2
                    .if_3_end: ; label = @4 entry depth = 1                                                                                                                            ; stack_depth = 2
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 3
                    CONST 29                                                                                                                                                           ; stack_depth = 4
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 5
                    CLZ                                                                                                                                                                ; stack_depth = 5
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 5
                    SUB                                                                                                                                                                ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 4
                    CONST 2                                                                                                                                                            ; stack_depth = 5
                    SHL                                                                                                                                                                ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    CONST 110                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 4
                    CONST 4095                                                                                                                                                         ; stack_depth = 5
                    LE_U                                                                                                                                                               ; stack_depth = 4
                    JIF .block_1_end ; relative depth = 0 entry depth = 1                                                                                                              ; stack_depth = 3
                    SEEK_SP -1 ; DROP                                                                                                                                                  ; stack_depth = 2
                    CONST 63                                                                                                                                                           ; stack_depth = 3
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 4
                    CONST 30                                                                                                                                                           ; stack_depth = 5
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 6
                    SUB                                                                                                                                                                ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 2                                                                                                                                                            ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 5
                    CONST 1                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    SUB                                                                                                                                                                ; stack_depth = 4
                    CONST 71                                                                                                                                                           ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOCAL_TEE $-2                                                                                                                                                      ; stack_depth = 4
                    LOCAL_GET $-2                                                                                                                                                      ; stack_depth = 5
                    CONST 63                                                                                                                                                           ; stack_depth = 6
                    GE_U                                                                                                                                                               ; stack_depth = 5
                    CALL @select                                                                                                                                                       ; stack_depth = 5
                    SEEK_SP -2 ; Adjust stack after select                                                                                                                             ; stack_depth = 3
                .block_1_end: ; label = @3 entry depth = 1                                                                                                                             ; stack_depth = 3
                LOCAL_TEE $-2                                                                                                                                                          ; stack_depth = 3
                CONST 4                                                                                                                                                                ; stack_depth = 4
                SHL                                                                                                                                                                    ; stack_depth = 3
                LOCAL_TEE $0                                                                                                                                                           ; stack_depth = 3
                CONST 160                                                                                                                                                              ; stack_depth = 4
                ADD                                                                                                                                                                    ; stack_depth = 3
                LOCAL_SET $3 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                CONST 168                                                                                                                                                              ; stack_depth = 4
                ADD                                                                                                                                                                    ; stack_depth = 3
                LOCAL_TEE $0                                                                                                                                                           ; stack_depth = 3
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 3
                LOCAL_SET $3 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 8 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                CONST 8                                                                                                                                                                ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 3
                LOCAL_SET $3 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 1192                                                                                                                                                             ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_SET $0                                                                                                                                                           ; stack_depth = 1
                CONST 1196                                                                                                                                                             ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_SET $2                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 2
                CONST 31                                                                                                                                                               ; stack_depth = 3
                AND                                                                                                                                                                    ; stack_depth = 2
                LOCAL_SET $1                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 2
                CONST 63                                                                                                                                                               ; stack_depth = 3
                AND                                                                                                                                                                    ; stack_depth = 2
                CONST 32                                                                                                                                                               ; stack_depth = 3
                GE_U                                                                                                                                                                   ; stack_depth = 2
                JZ .if_4_else ; label = @4                                                                                                                                             ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $-2                                                                                                                                                      ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    JMP .if_4_end ; Jumping over else                                                                                                                                  ; stack_depth = 2
                .if_4_else: ; label = @4 entry depth = 1                                                                                                                               ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    CONST 32                                                                                                                                                           ; stack_depth = 4
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 5
                    SUB                                                                                                                                                                ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $-2                                                                                                                                                      ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                .if_4_end: ; label = @3 entry depth = 1                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1                                                                                                                                                           ; stack_depth = 1
                CONST 1192                                                                                                                                                             ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                LOCAL_GET $1                                                                                                                                                           ; stack_depth = 4
                OR                                                                                                                                                                     ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 1196                                                                                                                                                             ; stack_depth = 2
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 3
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 4
                OR                                                                                                                                                                     ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $-3                                                                                                                                                          ; stack_depth = 2
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 3
                CONST 8                                                                                                                                                                ; stack_depth = 4
                ADD                                                                                                                                                                    ; stack_depth = 3
                LOCAL_TEE $-2                                                                                                                                                          ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 2
                CONST -4                                                                                                                                                               ; stack_depth = 3
                AND                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $-3                                                                                                                                                          ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                CONST 4                                                                                                                                                                ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $-2                                                                                                                                                          ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                  ; stack_depth = 1
            .if_2_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 1
            .if_2_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 1
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SUB                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 3
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 1
        .block_0_end: ; label = @1 entry depth = 0                                                                                                                                     ; stack_depth = 1
        LOCAL_GET $-3                                                                                                                                                                  ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        JMP .if_0_end ; Jumping over else                                                                                                                                              ; stack_depth = 2
    .if_0_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 2
        CONST 0                                                                                                                                                                        ; stack_depth = 1
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@malloc:
    CONST 0 ; 0/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/12 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/12 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/12 local                                                                                                                                                              ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        CONST 8                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $8                                                                                                                                                                   ; stack_depth = 0
        .block_1_start: ; label = @2                                                                                                                                                   ; stack_depth = 0
            .block_2_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 1
                CONST -57                                                                                                                                                              ; stack_depth = 2
                GT_U                                                                                                                                                                   ; stack_depth = 1
                JIF .block_2_end ; relative depth = 0 entry depth = 0                                                                                                                  ; stack_depth = 0
                .loop_0_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    CONST 8                                                                                                                                                            ; stack_depth = 1
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 3
                    CONST 8                                                                                                                                                            ; stack_depth = 4
                    LE_U                                                                                                                                                               ; stack_depth = 3
                    CALL @select                                                                                                                                                       ; stack_depth = 3
                    SEEK_SP -2 ; Adjust stack after select                                                                                                                             ; stack_depth = 1
                    LOCAL_SET $8                                                                                                                                                       ; stack_depth = 0
                    CONST 1196                                                                                                                                                         ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $5                                                                                                                                                       ; stack_depth = 0
                    CONST 1192                                                                                                                                                         ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_TEE $6                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $10                                                                                                                                                      ; stack_depth = 0
                    .block_3_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        CONST 8                                                                                                                                                        ; stack_depth = 1
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 2
                        CONST 3                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        CONST -4                                                                                                                                                       ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 3
                        CONST 8                                                                                                                                                        ; stack_depth = 4
                        LE_U                                                                                                                                                           ; stack_depth = 3
                        CALL @select                                                                                                                                                   ; stack_depth = 3
                        SEEK_SP -2 ; Adjust stack after select                                                                                                                         ; stack_depth = 1
                        LOCAL_TEE $-1                                                                                                                                                  ; stack_depth = 1
                        CONST 127                                                                                                                                                      ; stack_depth = 2
                        LE_U                                                                                                                                                           ; stack_depth = 1
                        JZ .if_0_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $-1                                                                                                                                              ; stack_depth = 1
                            CONST 3                                                                                                                                                    ; stack_depth = 2
                            SHR_U                                                                                                                                                      ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            SUB                                                                                                                                                        ; stack_depth = 1
                            JMP .block_3_end ; relative depth = 1 entry depth = 0                                                                                                      ; stack_depth = 1
                        .if_0_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 1
                        .if_0_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 1
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 2
                        CONST 29                                                                                                                                                       ; stack_depth = 3
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 4
                        CLZ                                                                                                                                                            ; stack_depth = 4
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 4
                        SUB                                                                                                                                                            ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        CONST 4                                                                                                                                                        ; stack_depth = 3
                        XOR                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 2                                                                                                                                                        ; stack_depth = 4
                        SHL                                                                                                                                                            ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        CONST 110                                                                                                                                                      ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_TEE $2                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 3
                        CONST 4095                                                                                                                                                     ; stack_depth = 4
                        LE_U                                                                                                                                                           ; stack_depth = 3
                        JIF .block_3_end ; relative depth = 0 entry depth = 0                                                                                                          ; stack_depth = 2
                        SEEK_SP -1 ; DROP                                                                                                                                              ; stack_depth = 1
                        CONST 63                                                                                                                                                       ; stack_depth = 2
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 3
                        CONST 30                                                                                                                                                       ; stack_depth = 4
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 5
                        SUB                                                                                                                                                            ; stack_depth = 4
                        SHR_U                                                                                                                                                          ; stack_depth = 3
                        CONST 2                                                                                                                                                        ; stack_depth = 4
                        XOR                                                                                                                                                            ; stack_depth = 3
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 4
                        CONST 1                                                                                                                                                        ; stack_depth = 5
                        SHL                                                                                                                                                            ; stack_depth = 4
                        SUB                                                                                                                                                            ; stack_depth = 3
                        CONST 71                                                                                                                                                       ; stack_depth = 4
                        ADD                                                                                                                                                            ; stack_depth = 3
                        LOCAL_TEE $0                                                                                                                                                   ; stack_depth = 3
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 4
                        CONST 63                                                                                                                                                       ; stack_depth = 5
                        GE_U                                                                                                                                                           ; stack_depth = 4
                        CALL @select                                                                                                                                                   ; stack_depth = 4
                        SEEK_SP -2 ; Adjust stack after select                                                                                                                         ; stack_depth = 2
                    .block_3_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 2
                    LOCAL_TEE $7                                                                                                                                                       ; stack_depth = 2
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 2
                    CONST 31                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    CONST 63                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 32                                                                                                                                                           ; stack_depth = 3
                    GE_U                                                                                                                                                               ; stack_depth = 2
                    JZ .if_1_else ; label = @5                                                                                                                                         ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $4                                                                                                                                                   ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        JMP .if_1_end ; Jumping over else                                                                                                                              ; stack_depth = 2
                    .if_1_else: ; label = @5 entry depth = 1                                                                                                                           ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $4                                                                                                                                                   ; stack_depth = 3
                        SHR_U                                                                                                                                                          ; stack_depth = 2
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        LOCAL_GET $4                                                                                                                                                   ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        SUB                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        CONST 32                                                                                                                                                       ; stack_depth = 3
                        LOCAL_GET $4                                                                                                                                                   ; stack_depth = 4
                        SUB                                                                                                                                                            ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        LOCAL_GET $10                                                                                                                                                  ; stack_depth = 3
                        LOCAL_GET $4                                                                                                                                                   ; stack_depth = 4
                        SHR_U                                                                                                                                                          ; stack_depth = 3
                        OR                                                                                                                                                             ; stack_depth = 2
                    .if_1_end: ; label = @4 entry depth = 1                                                                                                                            ; stack_depth = 2
                    LOCAL_TEE $9                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 1
                    .block_4_start: ; label = @5                                                                                                                                       ; stack_depth = 1
                        .block_5_start: ; label = @6                                                                                                                                   ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 3
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 3
                            OR                                                                                                                                                         ; stack_depth = 2
                            JZ .if_2_else ; label = @7                                                                                                                                 ; stack_depth = 1
                                .loop_1_start: ; label = @8                                                                                                                            ; stack_depth = 1
                                    LOCAL_GET $9                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $5                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    LOCAL_TEE $1                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $2                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $9                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 3
                                    CALL @func_13                                                                                                                                      ; stack_depth = 3
                                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                            ; stack_depth = 2
                                    LOCAL_TEE $9                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $6                                                                                                                                       ; stack_depth = 1
                                    CONST @global_6                                                                                                                                    ; stack_depth = 2
                                    LOAD32 ; global.get 6                                                                                                                              ; stack_depth = 2
                                    LOCAL_TEE $0                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $1                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $5                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $3                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $6                                                                                                                                       ; stack_depth = 2
                                    LOCAL_TEE $10                                                                                                                                      ; stack_depth = 2
                                    CONST 31                                                                                                                                           ; stack_depth = 3
                                    AND                                                                                                                                                ; stack_depth = 2
                                    LOCAL_SET $4                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $10                                                                                                                                      ; stack_depth = 2
                                    CONST 63                                                                                                                                           ; stack_depth = 3
                                    AND                                                                                                                                                ; stack_depth = 2
                                    CONST 32                                                                                                                                           ; stack_depth = 3
                                    GE_U                                                                                                                                               ; stack_depth = 2
                                    JZ .if_3_else ; label = @9                                                                                                                         ; stack_depth = 1
                                        CONST 0                                                                                                                                        ; stack_depth = 2
                                        LOCAL_SET $1                                                                                                                                   ; stack_depth = 1
                                        LOCAL_GET $2                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $4                                                                                                                                   ; stack_depth = 3
                                        SHR_U                                                                                                                                          ; stack_depth = 2
                                        JMP .if_3_end ; Jumping over else                                                                                                              ; stack_depth = 2
                                    .if_3_else: ; label = @9 entry depth = 1                                                                                                           ; stack_depth = 2
                                        LOCAL_GET $2                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $4                                                                                                                                   ; stack_depth = 3
                                        SHR_U                                                                                                                                          ; stack_depth = 2
                                        LOCAL_SET $1                                                                                                                                   ; stack_depth = 1
                                        CONST 1                                                                                                                                        ; stack_depth = 2
                                        LOCAL_GET $4                                                                                                                                   ; stack_depth = 3
                                        SHL                                                                                                                                            ; stack_depth = 2
                                        CONST 1                                                                                                                                        ; stack_depth = 3
                                        SUB                                                                                                                                            ; stack_depth = 2
                                        LOCAL_GET $2                                                                                                                                   ; stack_depth = 3
                                        AND                                                                                                                                            ; stack_depth = 2
                                        CONST 32                                                                                                                                       ; stack_depth = 3
                                        LOCAL_GET $4                                                                                                                                   ; stack_depth = 4
                                        SUB                                                                                                                                            ; stack_depth = 3
                                        SHL                                                                                                                                            ; stack_depth = 2
                                        LOCAL_GET $3                                                                                                                                   ; stack_depth = 3
                                        LOCAL_GET $4                                                                                                                                   ; stack_depth = 4
                                        SHR_U                                                                                                                                          ; stack_depth = 3
                                        OR                                                                                                                                             ; stack_depth = 2
                                    .if_3_end: ; label = @8 entry depth = 1                                                                                                            ; stack_depth = 2
                                    LOCAL_SET $6                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $5                                                                                                                                       ; stack_depth = 1
                                    .block_6_start: ; label = @9                                                                                                                       ; stack_depth = 1
                                        LOCAL_GET $9                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $7                                                                                                                                   ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOCAL_TEE $7                                                                                                                                   ; stack_depth = 2
                                        CONST 4                                                                                                                                        ; stack_depth = 3
                                        SHL                                                                                                                                            ; stack_depth = 2
                                        LOCAL_TEE $1                                                                                                                                   ; stack_depth = 2
                                        CONST 168                                                                                                                                      ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 2
                                        LOCAL_TEE $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 3
                                        CONST 160                                                                                                                                      ; stack_depth = 4
                                        ADD                                                                                                                                            ; stack_depth = 3
                                        LOCAL_TEE $3                                                                                                                                   ; stack_depth = 3
                                        NE                                                                                                                                             ; stack_depth = 2
                                        JZ .if_4_else ; label = @10                                                                                                                    ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $8                                                                                                                               ; stack_depth = 3
                                            LOCAL_GET $-1                                                                                                                              ; stack_depth = 4
                                            CALL @func_5                                                                                                                               ; stack_depth = 4
                                            SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                    ; stack_depth = 2
                                            LOCAL_TEE $2                                                                                                                               ; stack_depth = 2
                                            JIF .block_2_end ; relative depth = 7 entry depth = 0                                                                                      ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            CONST 4                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                  ; stack_depth = 2
                                            LOCAL_TEE $2                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 3
                                            CONST 8                                                                                                                                    ; stack_depth = 4
                                            ADD                                                                                                                                        ; stack_depth = 3
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                  ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 8 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            CONST 8                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                  ; stack_depth = 2
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 4 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 8 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 3
                                            CONST 164                                                                                                                                  ; stack_depth = 4
                                            ADD                                                                                                                                        ; stack_depth = 3
                                            LOCAL_TEE $1                                                                                                                               ; stack_depth = 3
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                  ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 4 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            CONST 4                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                  ; stack_depth = 2
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 8 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                 ; stack_depth = 1
                                            LOCAL_GET $7                                                                                                                               ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_SET $7                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $5                                                                                                                               ; stack_depth = 2
                                            LOCAL_SET $1                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $6                                                                                                                               ; stack_depth = 2
                                            LOCAL_SET $2                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            SHR_U                                                                                                                                      ; stack_depth = 2
                                            LOCAL_SET $3                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            AND                                                                                                                                        ; stack_depth = 2
                                            CONST 31                                                                                                                                   ; stack_depth = 3
                                            SHL                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 3
                                            CONST 1                                                                                                                                    ; stack_depth = 4
                                            SHR_U                                                                                                                                      ; stack_depth = 3
                                            OR                                                                                                                                         ; stack_depth = 2
                                            LOCAL_SET $0                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 2
                                            JMP .block_6_end ; relative depth = 1 entry depth = 1                                                                                      ; stack_depth = 2
                                        .if_4_else: ; label = @9 entry depth = 1                                                                                                       ; stack_depth = 2
                                        .if_4_end: ; label = @9 entry depth = 1                                                                                                        ; stack_depth = 2
                                        CONST 1192                                                                                                                                     ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 3
                                        LOCAL_SET $1                                                                                                                                   ; stack_depth = 2
                                        CONST 1196                                                                                                                                     ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 3
                                        LOCAL_SET $2                                                                                                                                   ; stack_depth = 2
                                        CONST -2                                                                                                                                       ; stack_depth = 3
                                        CONST -1                                                                                                                                       ; stack_depth = 4
                                        LOCAL_GET $7                                                                                                                                   ; stack_depth = 5
                                        CONST 0                                                                                                                                        ; stack_depth = 6
                                        CALL @func_16                                                                                                                                  ; stack_depth = 6
                                        SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                        ; stack_depth = 3
                                        LOCAL_SET $0                                                                                                                                   ; stack_depth = 2
                                        CONST @global_6                                                                                                                                ; stack_depth = 3
                                        LOAD32 ; global.get 6                                                                                                                          ; stack_depth = 3
                                        LOCAL_SET $3                                                                                                                                   ; stack_depth = 2
                                        CONST 1192                                                                                                                                     ; stack_depth = 3
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 4
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 5
                                        AND                                                                                                                                            ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                     ; stack_depth = 2
                                        CONST 1196                                                                                                                                     ; stack_depth = 3
                                        LOCAL_GET $2                                                                                                                                   ; stack_depth = 4
                                        LOCAL_GET $3                                                                                                                                   ; stack_depth = 5
                                        AND                                                                                                                                            ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                     ; stack_depth = 2
                                        LOCAL_GET $6                                                                                                                                   ; stack_depth = 3
                                        CONST 1                                                                                                                                        ; stack_depth = 4
                                        XOR                                                                                                                                            ; stack_depth = 3
                                        LOCAL_SET $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $5                                                                                                                                   ; stack_depth = 3
                                    .block_6_end: ; label = @8 entry depth = 1                                                                                                         ; stack_depth = 3
                                    LOCAL_SET $1                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 3
                                    LOCAL_SET $9                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $9                                                                                                                                       ; stack_depth = 3
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 4
                                    LOCAL_TEE $0                                                                                                                                       ; stack_depth = 4
                                    OR                                                                                                                                                 ; stack_depth = 3
                                    JIF .loop_1_start ; relative depth = 0 entry depth = 1                                                                                             ; stack_depth = 2
                                .loop_1_end: ; label = @7 entry depth = 1                                                                                                              ; stack_depth = 2
                                CONST 1196                                                                                                                                             ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 3
                                LOCAL_SET $5                                                                                                                                           ; stack_depth = 2
                                CONST 1192                                                                                                                                             ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 3
                                JMP .if_2_end ; Jumping over else                                                                                                                      ; stack_depth = 3
                            .if_2_else: ; label = @7 entry depth = 1                                                                                                                   ; stack_depth = 3
                                LOCAL_GET $6                                                                                                                                           ; stack_depth = 2
                            .if_2_end: ; label = @6 entry depth = 1                                                                                                                    ; stack_depth = 2
                            LOCAL_TEE $6                                                                                                                                               ; stack_depth = 2
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            LOCAL_GET $5                                                                                                                                               ; stack_depth = 3
                            OR                                                                                                                                                         ; stack_depth = 2
                            JZ .if_5_else ; label = @7                                                                                                                                 ; stack_depth = 1
                                CONST 63                                                                                                                                               ; stack_depth = 2
                                LOCAL_GET $5                                                                                                                                           ; stack_depth = 3
                                CLZ                                                                                                                                                    ; stack_depth = 3
                                LOCAL_TEE $3                                                                                                                                           ; stack_depth = 3
                                CONST 32                                                                                                                                               ; stack_depth = 4
                                EQ                                                                                                                                                     ; stack_depth = 3
                                JZ .if_6_else ; label = @8                                                                                                                             ; stack_depth = 2
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 3
                                    CLZ                                                                                                                                                ; stack_depth = 3
                                    CONST 32                                                                                                                                           ; stack_depth = 4
                                    ADD                                                                                                                                                ; stack_depth = 3
                                    JMP .if_6_end ; Jumping over else                                                                                                                  ; stack_depth = 3
                                .if_6_else: ; label = @8 entry depth = 2                                                                                                               ; stack_depth = 3
                                    LOCAL_GET $3                                                                                                                                       ; stack_depth = 3
                                .if_6_end: ; label = @7 entry depth = 2                                                                                                                ; stack_depth = 3
                                SUB                                                                                                                                                    ; stack_depth = 2
                                LOCAL_TEE $3                                                                                                                                           ; stack_depth = 2
                                CONST 4                                                                                                                                                ; stack_depth = 3
                                SHL                                                                                                                                                    ; stack_depth = 2
                                LOCAL_TEE $1                                                                                                                                           ; stack_depth = 2
                                CONST 168                                                                                                                                              ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 2
                                LOCAL_SET $0                                                                                                                                           ; stack_depth = 1
                                .block_7_start: ; label = @8                                                                                                                           ; stack_depth = 1
                                    LOCAL_GET $5                                                                                                                                       ; stack_depth = 2
                                    CONST 0                                                                                                                                            ; stack_depth = 3
                                    EQ                                                                                                                                                 ; stack_depth = 2
                                    LOCAL_GET $6                                                                                                                                       ; stack_depth = 3
                                    CONST 1073741824                                                                                                                                   ; stack_depth = 4
                                    LT_U                                                                                                                                               ; stack_depth = 3
                                    AND                                                                                                                                                ; stack_depth = 2
                                    JIF .block_7_end ; relative depth = 0 entry depth = 1                                                                                              ; stack_depth = 1
                                    CONST 99                                                                                                                                           ; stack_depth = 2
                                    LOCAL_SET $7                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 3
                                    CONST 160                                                                                                                                          ; stack_depth = 4
                                    ADD                                                                                                                                                ; stack_depth = 3
                                    LOCAL_TEE $1                                                                                                                                       ; stack_depth = 3
                                    EQ                                                                                                                                                 ; stack_depth = 2
                                    JIF .block_7_end ; relative depth = 0 entry depth = 1                                                                                              ; stack_depth = 1
                                    .loop_2_start: ; label = @9                                                                                                                        ; stack_depth = 1
                                        LOCAL_GET $7                                                                                                                                   ; stack_depth = 2
                                        CONST 0                                                                                                                                        ; stack_depth = 3
                                        EQ                                                                                                                                             ; stack_depth = 2
                                        JIF .block_7_end ; relative depth = 1 entry depth = 1                                                                                          ; stack_depth = 1
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $8                                                                                                                                   ; stack_depth = 3
                                        LOCAL_GET $-1                                                                                                                                  ; stack_depth = 4
                                        CALL @func_5                                                                                                                                   ; stack_depth = 4
                                        SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                        ; stack_depth = 2
                                        LOCAL_TEE $2                                                                                                                                   ; stack_depth = 2
                                        JIF .block_2_end ; relative depth = 6 entry depth = 0                                                                                          ; stack_depth = 1
                                        LOCAL_GET $7                                                                                                                                   ; stack_depth = 2
                                        CONST 1                                                                                                                                        ; stack_depth = 3
                                        SUB                                                                                                                                            ; stack_depth = 2
                                        LOCAL_SET $7                                                                                                                                   ; stack_depth = 1
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 2
                                        CONST 8                                                                                                                                        ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                      ; stack_depth = 2
                                        LOCAL_TEE $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 3
                                        NE                                                                                                                                             ; stack_depth = 2
                                        JIF .loop_2_start ; relative depth = 0 entry depth = 1                                                                                         ; stack_depth = 1
                                    .loop_2_end: ; label = @8 entry depth = 1                                                                                                          ; stack_depth = 1
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 1
                                .block_7_end: ; label = @7 entry depth = 1                                                                                                             ; stack_depth = 1
                                LOCAL_GET $-1                                                                                                                                          ; stack_depth = 2
                                CONST 48                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                CALL @func_4                                                                                                                                           ; stack_depth = 2
                                JIF .block_4_end ; relative depth = 2 entry depth = 1                                                                                                  ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                CONST 0                                                                                                                                                ; stack_depth = 3
                                EQ                                                                                                                                                     ; stack_depth = 2
                                JIF .block_1_end ; relative depth = 5 entry depth = 0                                                                                                  ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                LOCAL_GET $3                                                                                                                                           ; stack_depth = 3
                                CONST 4                                                                                                                                                ; stack_depth = 4
                                SHL                                                                                                                                                    ; stack_depth = 3
                                CONST 160                                                                                                                                              ; stack_depth = 4
                                ADD                                                                                                                                                    ; stack_depth = 3
                                LOCAL_TEE $1                                                                                                                                           ; stack_depth = 3
                                EQ                                                                                                                                                     ; stack_depth = 2
                                JIF .block_1_end ; relative depth = 5 entry depth = 0                                                                                                  ; stack_depth = 1
                                .loop_3_start: ; label = @8                                                                                                                            ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $8                                                                                                                                       ; stack_depth = 3
                                    LOCAL_GET $-1                                                                                                                                      ; stack_depth = 4
                                    CALL @func_5                                                                                                                                       ; stack_depth = 4
                                    SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                            ; stack_depth = 2
                                    LOCAL_TEE $2                                                                                                                                       ; stack_depth = 2
                                    JIF .block_2_end ; relative depth = 5 entry depth = 0                                                                                              ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    CONST 8                                                                                                                                            ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                          ; stack_depth = 2
                                    LOCAL_TEE $0                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 3
                                    NE                                                                                                                                                 ; stack_depth = 2
                                    JIF .loop_3_start ; relative depth = 0 entry depth = 1                                                                                             ; stack_depth = 1
                                .loop_3_end: ; label = @7 entry depth = 1                                                                                                              ; stack_depth = 1
                                JMP .block_1_end ; relative depth = 5 entry depth = 0                                                                                                  ; stack_depth = 1
                            .if_5_else: ; label = @6 entry depth = 1                                                                                                                   ; stack_depth = 1
                            .if_5_end: ; label = @6 entry depth = 1                                                                                                                    ; stack_depth = 1
                        .block_5_end: ; label = @5 entry depth = 1                                                                                                                     ; stack_depth = 1
                        LOCAL_GET $-1                                                                                                                                                  ; stack_depth = 2
                        CONST 48                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        CALL @func_4                                                                                                                                                   ; stack_depth = 2
                        CONST 0                                                                                                                                                        ; stack_depth = 3
                        EQ                                                                                                                                                             ; stack_depth = 2
                        JIF .block_1_end ; relative depth = 3 entry depth = 0                                                                                                          ; stack_depth = 1
                    .block_4_end: ; label = @4 entry depth = 1                                                                                                                         ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 3
                    CONST 1                                                                                                                                                            ; stack_depth = 4
                    SUB                                                                                                                                                                ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    JIF .block_2_end ; relative depth = 1 entry depth = 0                                                                                                              ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    CONST -57                                                                                                                                                          ; stack_depth = 3
                    LE_U                                                                                                                                                               ; stack_depth = 2
                    JIF .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                             ; stack_depth = 1
                .loop_0_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 1
            .block_2_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 2
        .block_1_end: ; label = @1 entry depth = 0                                                                                                                                     ; stack_depth = 2
        CONST 0                                                                                                                                                                        ; stack_depth = 3
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 3
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 2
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
@htonl:
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    CONST 16711680                                                                                                                                                                     ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST 65280                                                                                                                                                                        ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 24                                                                                                                                                                           ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@ntohs:
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    CONST 65535                                                                                                                                                                        ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_12:
    CONST 0 ; 0/7 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/7 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/7 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/7 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/7 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/7 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 6/7 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 2
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_TEE $5                                                                                                                                                                       ; stack_depth = 2
    MUL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $2                                                                                                                                                                       ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    MUL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $2                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    MUL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 65535                                                                                                                                                                        ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 3
    CONST 65535                                                                                                                                                                        ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 3
    MUL                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 4
    MUL                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 3
    MUL                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 65535                                                                                                                                                                        ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $6 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_6 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $6 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 6                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    CONST 65535                                                                                                                                                                        ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_13:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CONST 63                                                                                                                                                                       ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        CONST 1                                                                                                                                                                        ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 3
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 4
        CONST 0                                                                                                                                                                        ; stack_depth = 5
        EQ                                                                                                                                                                             ; stack_depth = 4
        SUB                                                                                                                                                                            ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        CLZ                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $-2                                                                                                                                                                  ; stack_depth = 2
        CONST 32                                                                                                                                                                       ; stack_depth = 3
        EQ                                                                                                                                                                             ; stack_depth = 2
        JZ .if_1_else ; label = @2                                                                                                                                                     ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CLZ                                                                                                                                                                        ; stack_depth = 2
            CONST 32                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            JMP .if_1_end ; Jumping over else                                                                                                                                          ; stack_depth = 2
        .if_1_else: ; label = @2 entry depth = 1                                                                                                                                       ; stack_depth = 2
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 2
        .if_1_end: ; label = @1 entry depth = 1                                                                                                                                        ; stack_depth = 2
        LOCAL_TEE $-2                                                                                                                                                                  ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 0
        CONST 0                                                                                                                                                                        ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        CONST 63                                                                                                                                                                       ; stack_depth = 3
        GT_U                                                                                                                                                                           ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 0
        CONST @global_6 ; Push global address                                                                                                                                          ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; global.set 6                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_SET $-2                                                                                                                                                                  ; stack_depth = 0
        RET                                                                                                                                                                            ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_6 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 6                                                                                                                                                             ; stack_depth = 0
    CONST 64                                                                                                                                                                           ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_14:
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CALL @func_12                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_15:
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
@func_16:
    CONST 0 ; 0/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 6/8 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 7/8 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $5                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $6                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $4                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 1
    CONST 31                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 32                                                                                                                                                                           ; stack_depth = 2
    GE_U                                                                                                                                                                               ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CONST -1                                                                                                                                                                       ; stack_depth = 1
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
        SHR_U                                                                                                                                                                          ; stack_depth = 1
        JMP .if_0_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_0_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST -1                                                                                                                                                                       ; stack_depth = 1
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
        SHR_U                                                                                                                                                                          ; stack_depth = 1
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 0
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 32                                                                                                                                                                       ; stack_depth = 2
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        CONST -1                                                                                                                                                                       ; stack_depth = 2
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 3
        SHR_U                                                                                                                                                                          ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $2                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $4                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 1
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 1
    CONST 31                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 32                                                                                                                                                                           ; stack_depth = 2
    GE_U                                                                                                                                                                               ; stack_depth = 1
    JZ .if_1_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 0
        CONST 0                                                                                                                                                                        ; stack_depth = 1
        JMP .if_1_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_1_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 32                                                                                                                                                                       ; stack_depth = 3
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 4
        SUB                                                                                                                                                                            ; stack_depth = 3
        SHR_U                                                                                                                                                                          ; stack_depth = 2
        AND                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $4                                                                                                                                                                   ; stack_depth = 2
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 3
        SHL                                                                                                                                                                            ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
    .if_1_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $5                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $6                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $4                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_TEE $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 1
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 1
    CONST 31                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 32                                                                                                                                                                           ; stack_depth = 2
    GE_U                                                                                                                                                                               ; stack_depth = 1
    JZ .if_2_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CONST -1                                                                                                                                                                       ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 0
        CONST 0                                                                                                                                                                        ; stack_depth = 1
        JMP .if_2_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_2_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST -1                                                                                                                                                                       ; stack_depth = 2
        CONST 32                                                                                                                                                                       ; stack_depth = 3
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 4
        SUB                                                                                                                                                                            ; stack_depth = 3
        SHR_U                                                                                                                                                                          ; stack_depth = 2
        AND                                                                                                                                                                            ; stack_depth = 1
        CONST -1                                                                                                                                                                       ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        SHL                                                                                                                                                                            ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 0
        CONST -1                                                                                                                                                                       ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
    .if_2_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    CONST 31                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    CONST 32                                                                                                                                                                           ; stack_depth = 2
    GE_U                                                                                                                                                                               ; stack_depth = 1
    JZ .if_3_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CONST 0                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $4                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $-4                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        SHR_U                                                                                                                                                                          ; stack_depth = 1
        JMP .if_3_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_3_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        LOCAL_GET $-4                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        SHR_U                                                                                                                                                                          ; stack_depth = 1
        LOCAL_SET $4                                                                                                                                                                   ; stack_depth = 0
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $-4                                                                                                                                                                  ; stack_depth = 2
        AND                                                                                                                                                                            ; stack_depth = 1
        CONST 32                                                                                                                                                                       ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        SHL                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        SHR_U                                                                                                                                                                          ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
    .if_3_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $7 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_6 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $7 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 6                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 9392

@global_1:
    u32[1]= 80

@global_2:
    u32[1]= 128

@global_3:
    u32[1]= 9392

@global_4:
    u32[1]= 0

@global_5:
    u32[1]= 0

@global_6:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[36]= 0

@data_0:
;pos=64
    u8[1]= 1

@dummy_1:
    u8[15]= 0

@data_1:
;pos=80
    u8[34]= 113 21 148 214 129 232 114 144 217 9 61 188 91 149 205 20 182 252 10 237 25 57 218 129 185 245 246 30 165 126 88 176 176 36

@dummy_2:
    u8[65422]= 0 ;114

;end of data pos=65536