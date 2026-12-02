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
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $7                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $11 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $11 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        GT_S                                                                                                                                                                           ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            .loop_0_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $7                                                                                                                                                           ; stack_depth = 1
                CONST 12                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_SET $6                                                                                                                                                           ; stack_depth = 0
                CONST 0                                                                                                                                                                ; stack_depth = 1
                LOCAL_SET $2                                                                                                                                                           ; stack_depth = 0
                CONST 64                                                                                                                                                               ; stack_depth = 1
                LOCAL_SET $3                                                                                                                                                           ; stack_depth = 0
                CONST 96                                                                                                                                                               ; stack_depth = 1
                LOCAL_SET $0                                                                                                                                                           ; stack_depth = 0
                .loop_1_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $5                                                                                                                                                       ; stack_depth = 2
                    CONST 2                                                                                                                                                            ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CALL @func_1                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    CONST 48                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    CALL @func_1                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $11 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 1 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $11 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    CONST 2                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    CONST 60                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    CONST 6                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    CALL @func_1                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $11 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 2 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $11 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    CONST 63                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CALL @func_1                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $11 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 3 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $11 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 1
                    CONST 3                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                    CONST 3                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 1
                    CONST 15                                                                                                                                                           ; stack_depth = 2
                    LT_U                                                                                                                                                               ; stack_depth = 1
                    JIF .loop_1_start ; relative depth = 0 entry depth = 0                                                                                                             ; stack_depth = 0
                .loop_1_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                CONST 15                                                                                                                                                               ; stack_depth = 3
                LT_U                                                                                                                                                                   ; stack_depth = 2
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    GE_U                                                                                                                                                               ; stack_depth = 2
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 2
                    JZ .if_2_else ; label = @5                                                                                                                                         ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        JMP .if_2_end ; Jumping over else                                                                                                                              ; stack_depth = 2
                    .if_2_else: ; label = @5 entry depth = 1                                                                                                                           ; stack_depth = 2
                        LOCAL_GET $3                                                                                                                                                   ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                       ; stack_depth = 2
                    .if_2_end: ; label = @4 entry depth = 1                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 2                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CALL @func_1                                                                                                                                                       ; stack_depth = 3
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 48                                                                                                                                                           ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 4
                    CONST 4                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    CALL @func_1                                                                                                                                                       ; stack_depth = 3
                    LOCAL_SET $11 ; Pop value into temp local                                                                                                                          ; stack_depth = 2
                    CONST 1 ; Push offset                                                                                                                                              ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $11 ; Restore Value                                                                                                                                      ; stack_depth = 3
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                          ; stack_depth = 1
                    CONST 61                                                                                                                                                           ; stack_depth = 2
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    JZ .if_3_else ; label = @5                                                                                                                                         ; stack_depth = 1
                        LOCAL_GET $3                                                                                                                                                   ; stack_depth = 2
                        JMP .if_3_end ; Jumping over else                                                                                                                              ; stack_depth = 2
                    .if_3_else: ; label = @5 entry depth = 1                                                                                                                           ; stack_depth = 2
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 2                                                                                                                                                        ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        CONST 60                                                                                                                                                       ; stack_depth = 3
                        AND                                                                                                                                                            ; stack_depth = 2
                        CALL @func_1                                                                                                                                                   ; stack_depth = 2
                    .if_3_end: ; label = @4 entry depth = 1                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 61                                                                                                                                                           ; stack_depth = 3
                    LOCAL_SET $11 ; Pop value into temp local                                                                                                                          ; stack_depth = 2
                    CONST 3 ; Push offset                                                                                                                                              ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $11 ; Restore Value                                                                                                                                      ; stack_depth = 3
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    LOCAL_SET $11 ; Pop value into temp local                                                                                                                          ; stack_depth = 2
                    CONST 2 ; Push offset                                                                                                                                              ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $11 ; Restore Value                                                                                                                                      ; stack_depth = 3
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    JMP .if_1_end ; Jumping over else                                                                                                                                  ; stack_depth = 2
                .if_1_else: ; label = @4 entry depth = 1                                                                                                                               ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                .if_1_end: ; label = @3 entry depth = 1                                                                                                                                ; stack_depth = 2
                LOCAL_TEE $0                                                                                                                                                           ; stack_depth = 2
                CONST 96                                                                                                                                                               ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                              ; stack_depth = 0
                CONST 0                                                                                                                                                                ; stack_depth = 1
                LOCAL_SET $0                                                                                                                                                           ; stack_depth = 0
                .block_1_start: ; label = @4                                                                                                                                           ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $9                                                                                                                                                       ; stack_depth = 0
                    CONST 0                                                                                                                                                            ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    CONST 0                                                                                                                                                            ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    CONST 96                                                                                                                                                           ; stack_depth = 1
                    LOCAL_SET $8                                                                                                                                                       ; stack_depth = 0
                    .block_2_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        .block_3_start: ; label = @6                                                                                                                                   ; stack_depth = 0
                            .block_4_start: ; label = @7                                                                                                                               ; stack_depth = 0
                                CONST 0                                                                                                                                                ; stack_depth = 1
                                LOCAL_GET $7                                                                                                                                           ; stack_depth = 2
                                CONST 12                                                                                                                                               ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                             ; stack_depth = 2
                                LOCAL_TEE $3                                                                                                                                           ; stack_depth = 2
                                CONST 0                                                                                                                                                ; stack_depth = 3
                                EQ                                                                                                                                                     ; stack_depth = 2
                                JIF .block_4_end ; relative depth = 0 entry depth = 0                                                                                                  ; stack_depth = 1
                                SEEK_SP -1 ; DROP                                                                                                                                      ; stack_depth = 0
                                .loop_2_start: ; label = @8                                                                                                                            ; stack_depth = 0
                                    .block_5_start: ; label = @9                                                                                                                       ; stack_depth = 0
                                        .block_6_start: ; label = @10                                                                                                                  ; stack_depth = 0
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 2
                                            GE_U                                                                                                                                       ; stack_depth = 1
                                            JZ .if_4_else ; label = @11                                                                                                                ; stack_depth = 0
                                                CONST 0                                                                                                                                ; stack_depth = 1
                                                LOCAL_SET $6                                                                                                                           ; stack_depth = 0
                                                JMP .block_6_end ; relative depth = 1 entry depth = 0                                                                                  ; stack_depth = 0
                                            .if_4_else: ; label = @10 entry depth = 0                                                                                                  ; stack_depth = 0
                                            .if_4_end: ; label = @10 entry depth = 0                                                                                                   ; stack_depth = 0
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 1
                                            CONST 96                                                                                                                                   ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                   ; stack_depth = 1
                                            CONST 32                                                                                                                                   ; stack_depth = 2
                                            EQ                                                                                                                                         ; stack_depth = 1
                                            LOCAL_TEE $6                                                                                                                               ; stack_depth = 1
                                            CONST 0                                                                                                                                    ; stack_depth = 2
                                            EQ                                                                                                                                         ; stack_depth = 1
                                            JIF .block_6_end ; relative depth = 0 entry depth = 0                                                                                      ; stack_depth = 0
                                            .loop_3_start: ; label = @11                                                                                                               ; stack_depth = 0
                                                LOCAL_GET $3                                                                                                                           ; stack_depth = 1
                                                LOCAL_GET $0                                                                                                                           ; stack_depth = 2
                                                CONST 1                                                                                                                                ; stack_depth = 3
                                                ADD                                                                                                                                    ; stack_depth = 2
                                                LOCAL_TEE $0                                                                                                                           ; stack_depth = 2
                                                NE                                                                                                                                     ; stack_depth = 1
                                                JZ .if_5_else ; label = @12                                                                                                            ; stack_depth = 0
                                                    LOCAL_GET $0                                                                                                                       ; stack_depth = 1
                                                    CONST 96                                                                                                                           ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                           ; stack_depth = 1
                                                    CONST 32                                                                                                                           ; stack_depth = 2
                                                    EQ                                                                                                                                 ; stack_depth = 1
                                                    JIF .loop_3_start ; relative depth = 1 entry depth = 0                                                                             ; stack_depth = 0
                                                    JMP .block_6_end ; relative depth = 2 entry depth = 0                                                                              ; stack_depth = 0
                                                .if_5_else: ; label = @11 entry depth = 0                                                                                              ; stack_depth = 0
                                                .if_5_end: ; label = @11 entry depth = 0                                                                                               ; stack_depth = 0
                                            .loop_3_end: ; label = @10 entry depth = 0                                                                                                 ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            LOCAL_SET $0                                                                                                                               ; stack_depth = 0
                                            JMP .block_5_end ; relative depth = 1 entry depth = 0                                                                                      ; stack_depth = 0
                                        .block_6_end: ; label = @9 entry depth = 0                                                                                                     ; stack_depth = 0
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 1
                                        LOCAL_GET $3                                                                                                                                   ; stack_depth = 2
                                        EQ                                                                                                                                             ; stack_depth = 1
                                        JZ .if_6_else ; label = @10                                                                                                                    ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            LOCAL_SET $0                                                                                                                               ; stack_depth = 0
                                            JMP .block_5_end ; relative depth = 1 entry depth = 0                                                                                      ; stack_depth = 0
                                        .if_6_else: ; label = @9 entry depth = 0                                                                                                       ; stack_depth = 0
                                        .if_6_end: ; label = @9 entry depth = 0                                                                                                        ; stack_depth = 0
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 1
                                        CONST 96                                                                                                                                       ; stack_depth = 2
                                        ADD                                                                                                                                            ; stack_depth = 1
                                        LOCAL_TEE $1                                                                                                                                   ; stack_depth = 1
                                         ; ** ERROR: memarg.align is not 2 for LOAD8S algin= 0                                                                                         ; stack_depth = 1
                                        LOAD8_S ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                     ; stack_depth = 1
                                        LOCAL_SET $5                                                                                                                                   ; stack_depth = 0
                                        .block_7_start: ; label = @10                                                                                                                  ; stack_depth = 0
                                            .block_8_start: ; label = @11                                                                                                              ; stack_depth = 0
                                                .block_9_start: ; label = @12                                                                                                          ; stack_depth = 0
                                                    .block_10_start: ; label = @13                                                                                                     ; stack_depth = 0
                                                        LOCAL_GET $3                                                                                                                   ; stack_depth = 1
                                                        LOCAL_GET $0                                                                                                                   ; stack_depth = 2
                                                        SUB                                                                                                                            ; stack_depth = 1
                                                        CONST 2                                                                                                                        ; stack_depth = 2
                                                        LT_U                                                                                                                           ; stack_depth = 1
                                                        JIF .block_10_end ; relative depth = 0 entry depth = 0                                                                         ; stack_depth = 0
                                                        LOCAL_GET $5                                                                                                                   ; stack_depth = 1
                                                        CONST 13                                                                                                                       ; stack_depth = 2
                                                        NE                                                                                                                             ; stack_depth = 1
                                                        JIF .block_10_end ; relative depth = 0 entry depth = 0                                                                         ; stack_depth = 0
                                                        LOCAL_GET $1                                                                                                                   ; stack_depth = 1
                                                        CONST 1                                                                                                                        ; stack_depth = 2
                                                        ADD                                                                                                                            ; stack_depth = 1
                                                        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                       ; stack_depth = 1
                                                        CONST 10                                                                                                                       ; stack_depth = 2
                                                        EQ                                                                                                                             ; stack_depth = 1
                                                        JIF .block_7_end ; relative depth = 3 entry depth = 0                                                                          ; stack_depth = 0
                                                        CONST 13                                                                                                                       ; stack_depth = 1
                                                        LOCAL_SET $5                                                                                                                   ; stack_depth = 0
                                                        LOCAL_GET $6                                                                                                                   ; stack_depth = 1
                                                        CONST 0                                                                                                                        ; stack_depth = 2
                                                        EQ                                                                                                                             ; stack_depth = 1
                                                        JIF .block_9_end ; relative depth = 1 entry depth = 0                                                                          ; stack_depth = 0
                                                        CONST -44                                                                                                                      ; stack_depth = 1
                                                        JMP .block_1_end ; relative depth = 9 entry depth = 0                                                                          ; stack_depth = 1
                                                    .block_10_end: ; label = @12 entry depth = 0                                                                                       ; stack_depth = 1
                                                    LOCAL_GET $5                                                                                                                       ; stack_depth = 2
                                                    CONST 10                                                                                                                           ; stack_depth = 3
                                                    EQ                                                                                                                                 ; stack_depth = 2
                                                    JIF .block_7_end ; relative depth = 2 entry depth = 0                                                                              ; stack_depth = 1
                                                    CONST -44                                                                                                                          ; stack_depth = 2
                                                    LOCAL_SET $1                                                                                                                       ; stack_depth = 1
                                                    LOCAL_GET $6                                                                                                                       ; stack_depth = 2
                                                    LOCAL_GET $5                                                                                                                       ; stack_depth = 3
                                                    CONST 0                                                                                                                            ; stack_depth = 4
                                                    LT_S                                                                                                                               ; stack_depth = 3
                                                    OR                                                                                                                                 ; stack_depth = 2
                                                    JIF .block_2_end ; relative depth = 7 entry depth = 0                                                                              ; stack_depth = 1
                                                    LOCAL_GET $5                                                                                                                       ; stack_depth = 2
                                                    CONST 61                                                                                                                           ; stack_depth = 3
                                                    NE                                                                                                                                 ; stack_depth = 2
                                                    JIF .block_9_end ; relative depth = 0 entry depth = 0                                                                              ; stack_depth = 1
                                                    LOCAL_GET $2                                                                                                                       ; stack_depth = 2
                                                    CONST 1                                                                                                                            ; stack_depth = 3
                                                    ADD                                                                                                                                ; stack_depth = 2
                                                    LOCAL_TEE $2                                                                                                                       ; stack_depth = 2
                                                    CONST 2                                                                                                                            ; stack_depth = 3
                                                    LE_U                                                                                                                               ; stack_depth = 2
                                                    JIF .block_8_end ; relative depth = 1 entry depth = 0                                                                              ; stack_depth = 1
                                                    JMP .block_2_end ; relative depth = 7 entry depth = 0                                                                              ; stack_depth = 1
                                                .block_9_end: ; label = @11 entry depth = 0                                                                                            ; stack_depth = 1
                                                CONST -44                                                                                                                              ; stack_depth = 2
                                                LOCAL_SET $1                                                                                                                           ; stack_depth = 1
                                                LOCAL_GET $2                                                                                                                           ; stack_depth = 2
                                                JIF .block_2_end ; relative depth = 6 entry depth = 0                                                                                  ; stack_depth = 1
                                                CONST 0                                                                                                                                ; stack_depth = 2
                                                LOCAL_SET $2                                                                                                                           ; stack_depth = 1
                                                LOCAL_GET $5                                                                                                                           ; stack_depth = 2
                                                CONST 255                                                                                                                              ; stack_depth = 3
                                                AND                                                                                                                                    ; stack_depth = 2
                                                CALL @func_2                                                                                                                           ; stack_depth = 2
                                                CONST 0                                                                                                                                ; stack_depth = 3
                                                LT_S                                                                                                                                   ; stack_depth = 2
                                                JIF .block_2_end ; relative depth = 6 entry depth = 0                                                                                  ; stack_depth = 1
                                            .block_8_end: ; label = @10 entry depth = 0                                                                                                ; stack_depth = 1
                                            LOCAL_GET $4                                                                                                                               ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_SET $4                                                                                                                               ; stack_depth = 1
                                        .block_7_end: ; label = @9 entry depth = 0                                                                                                     ; stack_depth = 1
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 2
                                        CONST 1                                                                                                                                        ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOCAL_TEE $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $3                                                                                                                                   ; stack_depth = 3
                                        LT_U                                                                                                                                           ; stack_depth = 2
                                        JIF .loop_2_start ; relative depth = 1 entry depth = 0                                                                                         ; stack_depth = 1
                                    .block_5_end: ; label = @8 entry depth = 0                                                                                                         ; stack_depth = 1
                                .loop_2_end: ; label = @7 entry depth = 0                                                                                                              ; stack_depth = 1
                                CONST 0                                                                                                                                                ; stack_depth = 2
                                LOCAL_GET $4                                                                                                                                           ; stack_depth = 3
                                CONST 0                                                                                                                                                ; stack_depth = 4
                                EQ                                                                                                                                                     ; stack_depth = 3
                                JIF .block_4_end ; relative depth = 0 entry depth = 0                                                                                                  ; stack_depth = 2
                                SEEK_SP -1 ; DROP                                                                                                                                      ; stack_depth = 1
                                CONST -42                                                                                                                                              ; stack_depth = 2
                                LOCAL_GET $4                                                                                                                                           ; stack_depth = 3
                                CONST 3                                                                                                                                                ; stack_depth = 4
                                SHR_U                                                                                                                                                  ; stack_depth = 3
                                CONST 6                                                                                                                                                ; stack_depth = 4
                                MUL                                                                                                                                                    ; stack_depth = 3
                                LOCAL_GET $2                                                                                                                                           ; stack_depth = 4
                                SUB                                                                                                                                                    ; stack_depth = 3
                                LOCAL_GET $4                                                                                                                                           ; stack_depth = 4
                                CONST 7                                                                                                                                                ; stack_depth = 5
                                AND                                                                                                                                                    ; stack_depth = 4
                                CONST 6                                                                                                                                                ; stack_depth = 5
                                MUL                                                                                                                                                    ; stack_depth = 4
                                CONST 7                                                                                                                                                ; stack_depth = 5
                                ADD                                                                                                                                                    ; stack_depth = 4
                                CONST 3                                                                                                                                                ; stack_depth = 5
                                SHR_U                                                                                                                                                  ; stack_depth = 4
                                ADD                                                                                                                                                    ; stack_depth = 3
                                LOCAL_TEE $2                                                                                                                                           ; stack_depth = 3
                                CONST 32                                                                                                                                               ; stack_depth = 4
                                GT_U                                                                                                                                                   ; stack_depth = 3
                                JIF .block_3_end ; relative depth = 1 entry depth = 0                                                                                                  ; stack_depth = 2
                                SEEK_SP -1 ; DROP                                                                                                                                      ; stack_depth = 1
                                CONST 128                                                                                                                                              ; stack_depth = 2
                                LOCAL_SET $1                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                JZ .if_7_else ; label = @8                                                                                                                             ; stack_depth = 1
                                    CONST 0                                                                                                                                            ; stack_depth = 2
                                    LOCAL_SET $4                                                                                                                                       ; stack_depth = 1
                                    CONST 0                                                                                                                                            ; stack_depth = 2
                                    LOCAL_SET $6                                                                                                                                       ; stack_depth = 1
                                    CONST 0                                                                                                                                            ; stack_depth = 2
                                    LOCAL_SET $2                                                                                                                                       ; stack_depth = 1
                                    .loop_4_start: ; label = @9                                                                                                                        ; stack_depth = 1
                                        .block_11_start: ; label = @10                                                                                                                 ; stack_depth = 1
                                            LOCAL_GET $8                                                                                                                               ; stack_depth = 2
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                   ; stack_depth = 2
                                            LOCAL_TEE $3                                                                                                                               ; stack_depth = 2
                                            CONST 10                                                                                                                                   ; stack_depth = 3
                                            SUB                                                                                                                                        ; stack_depth = 2
                                            LOCAL_TEE $5                                                                                                                               ; stack_depth = 2
                                            CONST 22                                                                                                                                   ; stack_depth = 3
                                            LE_U                                                                                                                                       ; stack_depth = 2
                                            CONST 0                                                                                                                                    ; stack_depth = 3
                                            CONST 1                                                                                                                                    ; stack_depth = 4
                                            LOCAL_GET $5                                                                                                                               ; stack_depth = 5
                                            SHL                                                                                                                                        ; stack_depth = 4
                                            CONST 4194313                                                                                                                              ; stack_depth = 5
                                            AND                                                                                                                                        ; stack_depth = 4
                                            CALL @select                                                                                                                               ; stack_depth = 4
                                            SEEK_SP -2 ; Adjust stack after select                                                                                                     ; stack_depth = 2
                                            JIF .block_11_end ; relative depth = 0 entry depth = 1                                                                                     ; stack_depth = 1
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 2
                                            CONST 6                                                                                                                                    ; stack_depth = 3
                                            SHL                                                                                                                                        ; stack_depth = 2
                                            LOCAL_SET $2                                                                                                                               ; stack_depth = 1
                                            .block_12_start: ; label = @11                                                                                                             ; stack_depth = 1
                                                LOCAL_GET $3                                                                                                                           ; stack_depth = 2
                                                CONST 61                                                                                                                               ; stack_depth = 3
                                                EQ                                                                                                                                     ; stack_depth = 2
                                                JZ .if_8_else ; label = @12                                                                                                            ; stack_depth = 1
                                                    LOCAL_GET $4                                                                                                                       ; stack_depth = 2
                                                    CONST 1                                                                                                                            ; stack_depth = 3
                                                    ADD                                                                                                                                ; stack_depth = 2
                                                    LOCAL_SET $4                                                                                                                       ; stack_depth = 1
                                                    JMP .block_12_end ; relative depth = 1 entry depth = 1                                                                             ; stack_depth = 1
                                                .if_8_else: ; label = @11 entry depth = 1                                                                                              ; stack_depth = 1
                                                .if_8_end: ; label = @11 entry depth = 1                                                                                               ; stack_depth = 1
                                                LOCAL_GET $3                                                                                                                           ; stack_depth = 2
                                                CALL @func_2                                                                                                                           ; stack_depth = 2
                                                LOCAL_GET $2                                                                                                                           ; stack_depth = 3
                                                OR                                                                                                                                     ; stack_depth = 2
                                                LOCAL_SET $2                                                                                                                           ; stack_depth = 1
                                            .block_12_end: ; label = @10 entry depth = 1                                                                                               ; stack_depth = 1
                                            LOCAL_GET $6                                                                                                                               ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_TEE $6                                                                                                                               ; stack_depth = 2
                                            CONST 4                                                                                                                                    ; stack_depth = 3
                                            NE                                                                                                                                         ; stack_depth = 2
                                            JIF .block_11_end ; relative depth = 0 entry depth = 1                                                                                     ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 3
                                            CONST 16                                                                                                                                   ; stack_depth = 4
                                            SHR_U                                                                                                                                      ; stack_depth = 3
                                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                  ; stack_depth = 1
                                            CONST 0                                                                                                                                    ; stack_depth = 2
                                            LOCAL_SET $6                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $4                                                                                                                               ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            GT_U                                                                                                                                       ; stack_depth = 2
                                            JZ .if_9_else ; label = @11                                                                                                                ; stack_depth = 1
                                                LOCAL_GET $1                                                                                                                           ; stack_depth = 2
                                                CONST 1                                                                                                                                ; stack_depth = 3
                                                ADD                                                                                                                                    ; stack_depth = 2
                                                LOCAL_SET $1                                                                                                                           ; stack_depth = 1
                                                JMP .block_11_end ; relative depth = 1 entry depth = 1                                                                                 ; stack_depth = 1
                                            .if_9_else: ; label = @10 entry depth = 1                                                                                                  ; stack_depth = 1
                                            .if_9_end: ; label = @10 entry depth = 1                                                                                                   ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 3
                                            CONST 8                                                                                                                                    ; stack_depth = 4
                                            SHR_U                                                                                                                                      ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 1 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                  ; stack_depth = 1
                                            LOCAL_GET $4                                                                                                                               ; stack_depth = 2
                                            JZ .if_10_else ; label = @11                                                                                                               ; stack_depth = 1
                                                LOCAL_GET $1                                                                                                                           ; stack_depth = 2
                                                CONST 2                                                                                                                                ; stack_depth = 3
                                                ADD                                                                                                                                    ; stack_depth = 2
                                                LOCAL_SET $1                                                                                                                           ; stack_depth = 1
                                                CONST 1                                                                                                                                ; stack_depth = 2
                                                LOCAL_SET $4                                                                                                                           ; stack_depth = 1
                                                JMP .block_11_end ; relative depth = 1 entry depth = 1                                                                                 ; stack_depth = 1
                                            .if_10_else: ; label = @10 entry depth = 1                                                                                                 ; stack_depth = 1
                                            .if_10_end: ; label = @10 entry depth = 1                                                                                                  ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 3
                                            LOCAL_SET $11 ; Pop value into temp local                                                                                                  ; stack_depth = 2
                                            CONST 2 ; Push offset                                                                                                                      ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $11 ; Restore Value                                                                                                              ; stack_depth = 3
                                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                  ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            CONST 3                                                                                                                                    ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_SET $1                                                                                                                               ; stack_depth = 1
                                            CONST 0                                                                                                                                    ; stack_depth = 2
                                            LOCAL_SET $4                                                                                                                               ; stack_depth = 1
                                        .block_11_end: ; label = @9 entry depth = 1                                                                                                    ; stack_depth = 1
                                        LOCAL_GET $8                                                                                                                                   ; stack_depth = 2
                                        CONST 1                                                                                                                                        ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOCAL_SET $8                                                                                                                                   ; stack_depth = 1
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 2
                                        CONST 1                                                                                                                                        ; stack_depth = 3
                                        SUB                                                                                                                                            ; stack_depth = 2
                                        LOCAL_TEE $0                                                                                                                                   ; stack_depth = 2
                                        JIF .loop_4_start ; relative depth = 0 entry depth = 1                                                                                         ; stack_depth = 1
                                    .loop_4_end: ; label = @8 entry depth = 1                                                                                                          ; stack_depth = 1
                                .if_7_else: ; label = @7 entry depth = 1                                                                                                               ; stack_depth = 1
                                .if_7_end: ; label = @7 entry depth = 1                                                                                                                ; stack_depth = 1
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 2
                                CONST 128                                                                                                                                              ; stack_depth = 3
                                SUB                                                                                                                                                    ; stack_depth = 2
                            .block_4_end: ; label = @6 entry depth = 0                                                                                                                 ; stack_depth = 2
                            LOCAL_SET $2                                                                                                                                               ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                        .block_3_end: ; label = @5 entry depth = 0                                                                                                                     ; stack_depth = 2
                        LOCAL_SET $1                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $9                                                                                                                                                   ; stack_depth = 2
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 3
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                     ; stack_depth = 1
                    .block_2_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                .block_1_end: ; label = @3 entry depth = 0                                                                                                                             ; stack_depth = 2
                LOCAL_TEE $0                                                                                                                                                           ; stack_depth = 2
                JIF .block_0_end ; relative depth = 2 entry depth = 0                                                                                                                  ; stack_depth = 1
                LOCAL_GET $10                                                                                                                                                          ; stack_depth = 2
                CONST 1                                                                                                                                                                ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_TEE $10                                                                                                                                                          ; stack_depth = 2
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 3
                NE                                                                                                                                                                     ; stack_depth = 2
                JIF .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                                 ; stack_depth = 1
            .loop_0_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 1
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 1
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 1
        CONST 128                                                                                                                                                                      ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 1
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 1
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 2
    CONST 16                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_SET $11 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 2
    LOCAL_GET $11 ; Restore Value                                                                                                                                                      ; stack_depth = 3
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 1
    RET                                                                                                                                                                                ; stack_depth = 1
     ; Should have returned                                                                                                                                                            ; stack_depth = 1
@func_1:
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 16321                                                                                                                                                                        ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 63                                                                                                                                                                           ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    SUB                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    CONST -1                                                                                                                                                                           ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    CONST 47                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 16322                                                                                                                                                                        ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 62                                                                                                                                                                           ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST -1                                                                                                                                                                           ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    CONST 43                                                                                                                                                                           ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 4                                                                                                                                                                            ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 65484                                                                                                                                                                        ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 61                                                                                                                                                                           ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    OR                                                                                                                                                                                 ; stack_depth = 4
    CONST 8                                                                                                                                                                            ; stack_depth = 5
    SHR_U                                                                                                                                                                              ; stack_depth = 4
    CONST -1                                                                                                                                                                           ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 71                                                                                                                                                                           ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST 65510                                                                                                                                                                        ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 51                                                                                                                                                                           ; stack_depth = 6
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    OR                                                                                                                                                                                 ; stack_depth = 5
    CONST 8                                                                                                                                                                            ; stack_depth = 6
    SHR_U                                                                                                                                                                              ; stack_depth = 5
    CONST -1                                                                                                                                                                           ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST 65                                                                                                                                                                           ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 25                                                                                                                                                                           ; stack_depth = 6
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    CONST 8                                                                                                                                                                            ; stack_depth = 7
    SHR_U                                                                                                                                                                              ; stack_depth = 6
    CONST -1                                                                                                                                                                           ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    OR                                                                                                                                                                                 ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    CONST 255                                                                                                                                                                          ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_2:
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 17                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 65489                                                                                                                                                                        ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    CONST 47                                                                                                                                                                           ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    SUB                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    CONST -1                                                                                                                                                                           ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 20                                                                                                                                                                           ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 65493                                                                                                                                                                        ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    CONST 43                                                                                                                                                                           ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    CONST -1                                                                                                                                                                           ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 5                                                                                                                                                                            ; stack_depth = 4
    ADD                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 65488                                                                                                                                                                        ; stack_depth = 5
    ADD                                                                                                                                                                                ; stack_depth = 4
    CONST 57                                                                                                                                                                           ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    SUB                                                                                                                                                                                ; stack_depth = 5
    OR                                                                                                                                                                                 ; stack_depth = 4
    CONST 8                                                                                                                                                                            ; stack_depth = 5
    SHR_U                                                                                                                                                                              ; stack_depth = 4
    CONST -1                                                                                                                                                                           ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CONST 70                                                                                                                                                                           ; stack_depth = 5
    SUB                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST 65439                                                                                                                                                                        ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    CONST 122                                                                                                                                                                          ; stack_depth = 6
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 7
    SUB                                                                                                                                                                                ; stack_depth = 6
    OR                                                                                                                                                                                 ; stack_depth = 5
    CONST 8                                                                                                                                                                            ; stack_depth = 6
    SHR_U                                                                                                                                                                              ; stack_depth = 5
    CONST -1                                                                                                                                                                           ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    AND                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST -64                                                                                                                                                                          ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    CONST 65471                                                                                                                                                                        ; stack_depth = 7
    ADD                                                                                                                                                                                ; stack_depth = 6
    CONST 90                                                                                                                                                                           ; stack_depth = 7
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 8
    SUB                                                                                                                                                                                ; stack_depth = 7
    OR                                                                                                                                                                                 ; stack_depth = 6
    CONST 8                                                                                                                                                                            ; stack_depth = 7
    SHR_U                                                                                                                                                                              ; stack_depth = 6
    CONST -1                                                                                                                                                                           ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    AND                                                                                                                                                                                ; stack_depth = 5
    OR                                                                                                                                                                                 ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    CONST 24                                                                                                                                                                           ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    CONST 16777216                                                                                                                                                                     ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    CONST 24                                                                                                                                                                           ; stack_depth = 2
    SHR_S                                                                                                                                                                              ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@__errno_location:
    CONST 176                                                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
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
        CONST 160                                                                                                                                                                      ; stack_depth = 1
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
            CONST 160                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 1
        .block_1_end: ; label = @1 entry depth = 0                                                                                                                                     ; stack_depth = 1
        CONST 176                                                                                                                                                                      ; stack_depth = 2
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
                CONST 1216                                                                                                                                                             ; stack_depth = 2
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
                CONST 1216                                                                                                                                                             ; stack_depth = 2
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
        CONST 192                                                                                                                                                                      ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOCAL_SET $5 ; Pop value into temp local                                                                                                                                       ; stack_depth = 3
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOCAL_GET $5 ; Restore Value                                                                                                                                                   ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 3
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 4
        CONST 200                                                                                                                                                                      ; stack_depth = 5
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
        CONST 1224                                                                                                                                                                     ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 3
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 2
        CONST 1228                                                                                                                                                                     ; stack_depth = 3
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
        CONST 1224                                                                                                                                                                     ; stack_depth = 3
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        OR                                                                                                                                                                             ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 1228                                                                                                                                                                     ; stack_depth = 3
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
                CONST 192                                                                                                                                                              ; stack_depth = 4
                ADD                                                                                                                                                                    ; stack_depth = 3
                LOCAL_SET $3 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                CONST 200                                                                                                                                                              ; stack_depth = 4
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
                CONST 1224                                                                                                                                                             ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_SET $0                                                                                                                                                           ; stack_depth = 1
                CONST 1228                                                                                                                                                             ; stack_depth = 2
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
                CONST 1224                                                                                                                                                             ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                LOCAL_GET $1                                                                                                                                                           ; stack_depth = 4
                OR                                                                                                                                                                     ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 1228                                                                                                                                                             ; stack_depth = 2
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
                    CONST 1228                                                                                                                                                         ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $5                                                                                                                                                       ; stack_depth = 0
                    CONST 1224                                                                                                                                                         ; stack_depth = 1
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
                                    CALL @func_12                                                                                                                                      ; stack_depth = 3
                                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                            ; stack_depth = 2
                                    LOCAL_TEE $9                                                                                                                                       ; stack_depth = 2
                                    LOCAL_SET $6                                                                                                                                       ; stack_depth = 1
                                    CONST @global_7                                                                                                                                    ; stack_depth = 2
                                    LOAD32 ; global.get 7                                                                                                                              ; stack_depth = 2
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
                                        CONST 200                                                                                                                                      ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 2
                                        LOCAL_TEE $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 3
                                        CONST 192                                                                                                                                      ; stack_depth = 4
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
                                            CONST 196                                                                                                                                  ; stack_depth = 4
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
                                        CONST 1224                                                                                                                                     ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 3
                                        LOCAL_SET $1                                                                                                                                   ; stack_depth = 2
                                        CONST 1228                                                                                                                                     ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 3
                                        LOCAL_SET $2                                                                                                                                   ; stack_depth = 2
                                        CONST -2                                                                                                                                       ; stack_depth = 3
                                        CONST -1                                                                                                                                       ; stack_depth = 4
                                        LOCAL_GET $7                                                                                                                                   ; stack_depth = 5
                                        CONST 0                                                                                                                                        ; stack_depth = 6
                                        CALL @func_13                                                                                                                                  ; stack_depth = 6
                                        SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                        ; stack_depth = 3
                                        LOCAL_SET $0                                                                                                                                   ; stack_depth = 2
                                        CONST @global_7                                                                                                                                ; stack_depth = 3
                                        LOAD32 ; global.get 7                                                                                                                          ; stack_depth = 3
                                        LOCAL_SET $3                                                                                                                                   ; stack_depth = 2
                                        CONST 1224                                                                                                                                     ; stack_depth = 3
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 4
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 5
                                        AND                                                                                                                                            ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                     ; stack_depth = 2
                                        CONST 1228                                                                                                                                     ; stack_depth = 3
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
                                CONST 1228                                                                                                                                             ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 3
                                LOCAL_SET $5                                                                                                                                           ; stack_depth = 2
                                CONST 1224                                                                                                                                             ; stack_depth = 3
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
                                CONST 200                                                                                                                                              ; stack_depth = 3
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
                                    CONST 192                                                                                                                                          ; stack_depth = 4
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
                                CONST 192                                                                                                                                              ; stack_depth = 4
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
        CONST @global_7 ; Push global address                                                                                                                                          ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; global.set 7                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_SET $-2                                                                                                                                                                  ; stack_depth = 0
        RET                                                                                                                                                                            ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_7 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 7                                                                                                                                                             ; stack_depth = 0
    CONST 64                                                                                                                                                                           ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_13:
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
    CONST @global_7 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $7 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 7                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 9424

@global_1:
    u32[1]= 96

@global_2:
    u32[1]= 64

@global_3:
    u32[1]= 128

@global_4:
    u32[1]= 9424

@global_5:
    u32[1]= 0

@global_6:
    u32[1]= 0

@global_7:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[32]= 0

@data_0:
;pos=64
    u8[15]= 72 101 108 108 111 44 32 87 111 114 108 100 33 33 33

@dummy_1:
    u8[17]= 0

@data_1:
;pos=96
    u8[66]= 80 76 65 67 69 72 79 76 68 69 82 95 83 84 82 73 78 71 95 51 50 95 67 72 65 82 83 95 0 0 0 0 80 76 65 67 69 72 79 76 68 69 82 95 83 84 82 73 78 71 95 51 50 95 67 72 65 82 83 95 0 0 0 0 208 36

@dummy_2:
    u8[65374]= 0 ;162

;end of data pos=65536