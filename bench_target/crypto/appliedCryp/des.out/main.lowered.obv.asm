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
    CONST 0 ; 0/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/13 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/13 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/13 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 12/13 local                                                                                                                                                              ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 272                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $6                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $12 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $12 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 0                                                                                                                                                                            ; stack_depth = 4
    GT_S                                                                                                                                                                               ; stack_depth = 3
    CALL @select                                                                                                                                                                       ; stack_depth = 3
    SEEK_SP -2 ; Adjust stack after select                                                                                                                                             ; stack_depth = 1
    LOCAL_SET $9                                                                                                                                                                       ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $8                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $9                                                                                                                                                                   ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            CONST 256                                                                                                                                                                  ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            .loop_1_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_1_else: ; label = @4 entry depth = 0                                                                                                                               ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 1
            .loop_1_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST 384                                                                                                                                                                  ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $12 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $12 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            .loop_2_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 56                                                                                                                                                               ; stack_depth = 2
                EQ                                                                                                                                                                     ; stack_depth = 1
                JZ .if_2_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    .block_0_start: ; label = @5                                                                                                                                       ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        CONST 156                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_SET $10                                                                                                                                                  ; stack_depth = 0
                        CONST 0                                                                                                                                                        ; stack_depth = 1
                        LOCAL_SET $2                                                                                                                                                   ; stack_depth = 0
                        .loop_3_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            CONST 16                                                                                                                                                   ; stack_depth = 2
                            EQ                                                                                                                                                         ; stack_depth = 1
                            JIF .block_0_end ; relative depth = 1 entry depth = 0                                                                                                      ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 2
                            CONST 3                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $4                                                                                                                                               ; stack_depth = 1
                            LOCAL_TEE $0                                                                                                                                               ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                 ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            LOCAL_SET $12 ; Pop value into temp local                                                                                                                  ; stack_depth = 1
                            CONST 4 ; Push offset                                                                                                                                      ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $12 ; Restore Value                                                                                                                              ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                 ; stack_depth = 0
                            LOCAL_GET $4                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            OR                                                                                                                                                         ; stack_depth = 1
                            LOCAL_SET $11                                                                                                                                              ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            CONST 384                                                                                                                                                  ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                   ; stack_depth = 1
                            LOCAL_SET $3                                                                                                                                               ; stack_depth = 0
                            CONST 0                                                                                                                                                    ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            .loop_4_start: ; label = @7                                                                                                                                ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 28                                                                                                                                               ; stack_depth = 2
                                EQ                                                                                                                                                     ; stack_depth = 1
                                JZ .if_3_else ; label = @8                                                                                                                             ; stack_depth = 0
                                    CONST 0                                                                                                                                            ; stack_depth = 1
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 0
                                    .loop_5_start: ; label = @9                                                                                                                        ; stack_depth = 0
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 1
                                        CONST 28                                                                                                                                       ; stack_depth = 2
                                        EQ                                                                                                                                             ; stack_depth = 1
                                        JZ .if_4_else ; label = @10                                                                                                                    ; stack_depth = 0
                                            CONST 0                                                                                                                                    ; stack_depth = 1
                                            LOCAL_SET $5                                                                                                                               ; stack_depth = 0
                                            CONST -24                                                                                                                                  ; stack_depth = 1
                                            LOCAL_SET $0                                                                                                                               ; stack_depth = 0
                                            CONST 512                                                                                                                                  ; stack_depth = 1
                                            LOCAL_SET $3                                                                                                                               ; stack_depth = 0
                                            CONST 0                                                                                                                                    ; stack_depth = 1
                                            LOCAL_SET $7                                                                                                                               ; stack_depth = 0
                                            .loop_6_start: ; label = @11                                                                                                               ; stack_depth = 0
                                                LOCAL_GET $0                                                                                                                           ; stack_depth = 1
                                                JZ .if_5_else ; label = @12                                                                                                            ; stack_depth = 0
                                                    LOCAL_GET $0                                                                                                                       ; stack_depth = 1
                                                    CONST 472                                                                                                                          ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                           ; stack_depth = 1
                                                    LOCAL_GET $1                                                                                                                       ; stack_depth = 2
                                                    CONST 128                                                                                                                          ; stack_depth = 3
                                                    ADD                                                                                                                                ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                           ; stack_depth = 1
                                                    JZ .if_6_else ; label = @13                                                                                                        ; stack_depth = 0
                                                        LOCAL_GET $4                                                                                                                   ; stack_depth = 1
                                                        LOCAL_GET $7                                                                                                                   ; stack_depth = 2
                                                        LOCAL_GET $3                                                                                                                   ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                      ; stack_depth = 3
                                                        OR                                                                                                                             ; stack_depth = 2
                                                        LOCAL_TEE $7                                                                                                                   ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                     ; stack_depth = 0
                                                    .if_6_else: ; label = @12 entry depth = 0                                                                                          ; stack_depth = 0
                                                    .if_6_end: ; label = @12 entry depth = 0                                                                                           ; stack_depth = 0
                                                    LOCAL_GET $0                                                                                                                       ; stack_depth = 1
                                                    CONST 496                                                                                                                          ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                           ; stack_depth = 1
                                                    LOCAL_GET $1                                                                                                                       ; stack_depth = 2
                                                    CONST 128                                                                                                                          ; stack_depth = 3
                                                    ADD                                                                                                                                ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                           ; stack_depth = 1
                                                    JZ .if_7_else ; label = @13                                                                                                        ; stack_depth = 0
                                                        LOCAL_GET $11                                                                                                                  ; stack_depth = 1
                                                        LOCAL_GET $5                                                                                                                   ; stack_depth = 2
                                                        LOCAL_GET $3                                                                                                                   ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                      ; stack_depth = 3
                                                        OR                                                                                                                             ; stack_depth = 2
                                                        LOCAL_TEE $5                                                                                                                   ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                     ; stack_depth = 0
                                                    .if_7_else: ; label = @12 entry depth = 0                                                                                          ; stack_depth = 0
                                                    .if_7_end: ; label = @12 entry depth = 0                                                                                           ; stack_depth = 0
                                                    LOCAL_GET $3                                                                                                                       ; stack_depth = 1
                                                    CONST 4                                                                                                                            ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOCAL_SET $3                                                                                                                       ; stack_depth = 0
                                                    LOCAL_GET $0                                                                                                                       ; stack_depth = 1
                                                    CONST 1                                                                                                                            ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOCAL_SET $0                                                                                                                       ; stack_depth = 0
                                                    JMP .loop_6_start ; relative depth = 1 entry depth = 0                                                                             ; stack_depth = 0
                                                .if_5_else: ; label = @11 entry depth = 0                                                                                              ; stack_depth = 0
                                                .if_5_end: ; label = @11 entry depth = 0                                                                                               ; stack_depth = 0
                                            .loop_6_end: ; label = @10 entry depth = 0                                                                                                 ; stack_depth = 0
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 1
                                            CONST 1                                                                                                                                    ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $2                                                                                                                               ; stack_depth = 0
                                            JMP .loop_3_start ; relative depth = 4 entry depth = 0                                                                                     ; stack_depth = 0
                                        .if_4_else: ; label = @10 entry depth = 0                                                                                                      ; stack_depth = 0
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $10                                                                                                                              ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            CONST 192                                                                                                                                  ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 3
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 4
                                            ADD                                                                                                                                        ; stack_depth = 3
                                            LOCAL_TEE $5                                                                                                                               ; stack_depth = 3
                                            CONST 28                                                                                                                                   ; stack_depth = 4
                                            ADD                                                                                                                                        ; stack_depth = 3
                                            LOCAL_TEE $7                                                                                                                               ; stack_depth = 3
                                            LOCAL_GET $5                                                                                                                               ; stack_depth = 4
                                            LOCAL_GET $7                                                                                                                               ; stack_depth = 5
                                            CONST 56                                                                                                                                   ; stack_depth = 6
                                            LT_U                                                                                                                                       ; stack_depth = 5
                                            CALL @select                                                                                                                               ; stack_depth = 5
                                            SEEK_SP -2 ; Adjust stack after select                                                                                                     ; stack_depth = 3
                                            ADD                                                                                                                                        ; stack_depth = 2
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                   ; stack_depth = 2
                                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                  ; stack_depth = 0
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 1
                                            CONST 1                                                                                                                                    ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $0                                                                                                                               ; stack_depth = 0
                                            JMP .loop_5_start ; relative depth = 1 entry depth = 0                                                                                     ; stack_depth = 0
                                        .if_4_end: ; label = @9 entry depth = 0                                                                                                        ; stack_depth = 0
                                        EXIT ; Unreachable                                                                                                                             ; stack_depth = 0
                                    .loop_5_end: ; label = @8 entry depth = 0                                                                                                          ; stack_depth = 0
                                    EXIT ; Unreachable                                                                                                                                 ; stack_depth = 0
                                    JMP .if_3_end ; Jumping over else                                                                                                                  ; stack_depth = 0
                                .if_3_else: ; label = @8 entry depth = 0                                                                                                               ; stack_depth = 0
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 1
                                    CONST 128                                                                                                                                          ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 2
                                    CONST 192                                                                                                                                          ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 3
                                    LOCAL_GET $3                                                                                                                                       ; stack_depth = 4
                                    ADD                                                                                                                                                ; stack_depth = 3
                                    LOCAL_TEE $5                                                                                                                                       ; stack_depth = 3
                                    LOCAL_GET $5                                                                                                                                       ; stack_depth = 4
                                    CONST 28                                                                                                                                           ; stack_depth = 5
                                    SUB                                                                                                                                                ; stack_depth = 4
                                    LOCAL_GET $5                                                                                                                                       ; stack_depth = 5
                                    CONST 28                                                                                                                                           ; stack_depth = 6
                                    LT_U                                                                                                                                               ; stack_depth = 5
                                    CALL @select                                                                                                                                       ; stack_depth = 5
                                    SEEK_SP -2 ; Adjust stack after select                                                                                                             ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                           ; stack_depth = 2
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                          ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    CONST 1                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 0
                                    JMP .loop_4_start ; relative depth = 1 entry depth = 0                                                                                             ; stack_depth = 0
                                .if_3_end: ; label = @7 entry depth = 0                                                                                                                ; stack_depth = 0
                                EXIT ; Unreachable                                                                                                                                     ; stack_depth = 0
                            .loop_4_end: ; label = @6 entry depth = 0                                                                                                                  ; stack_depth = 0
                            EXIT ; Unreachable                                                                                                                                         ; stack_depth = 0
                        .loop_3_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        EXIT ; Unreachable                                                                                                                                             ; stack_depth = 0
                    .block_0_end: ; label = @4 entry depth = 0                                                                                                                         ; stack_depth = 0
                    JMP .if_2_end ; Jumping over else                                                                                                                                  ; stack_depth = 0
                .if_2_else: ; label = @4 entry depth = 0                                                                                                                               ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 192                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    CONST 320                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    CONST 3                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 2688                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 0                                                                                                                                                            ; stack_depth = 3
                    NE                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_2_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_2_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            .loop_7_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 128                                                                                                                                                              ; stack_depth = 2
                EQ                                                                                                                                                                     ; stack_depth = 1
                JZ .if_8_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    CONST 0                                                                                                                                                            ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    .loop_8_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 128                                                                                                                                                      ; stack_depth = 2
                        NE                                                                                                                                                             ; stack_depth = 1
                        JZ .if_9_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 2816                                                                                                                                                 ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            CONST 256                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                 ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            JMP .loop_8_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_9_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        .if_9_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                    .loop_8_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 384                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $12 ; Pop value into temp local                                                                                                                          ; stack_depth = 0
                    CONST @global_0 ; Push global address                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $12 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; global.set 0                                                                                                                                             ; stack_depth = 0
                    JMP .if_8_end ; Jumping over else                                                                                                                                  ; stack_depth = 0
                .if_8_else: ; label = @4 entry depth = 0                                                                                                                               ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 256                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    CONST 1056964608                                                                                                                                                   ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    CONST 16                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 4128768                                                                                                                                                      ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 3
                    CONST 63                                                                                                                                                           ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 16128                                                                                                                                                        ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    CONST 6                                                                                                                                                            ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 63                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 10                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 16128                                                                                                                                                        ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHL                                                                                                                                                                ; stack_depth = 4
                    CONST 1056964608                                                                                                                                                   ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 5
                    CONST 10                                                                                                                                                           ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4128768                                                                                                                                                      ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    OR                                                                                                                                                                 ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_7_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_8_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_7_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            .loop_9_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 1
                CONST 128                                                                                                                                                              ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_10_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 1
                    CONST 16                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 2
                    CONST 2816                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $-1                                                                                                                                                      ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $-1                                                                                                                                                      ; stack_depth = 0
                    JMP .loop_9_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_10_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_10_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
            .loop_9_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 1
            CONST 2752                                                                                                                                                                 ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $-1                                                                                                                                                              ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 16711680                                                                                                                                                             ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 65280                                                                                                                                                                ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 4
            CONST 24                                                                                                                                                                   ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_SET $12 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $12 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 1
            CONST 2756                                                                                                                                                                 ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $-1                                                                                                                                                              ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 16711680                                                                                                                                                             ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 65280                                                                                                                                                                ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 4
            CONST 24                                                                                                                                                                   ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_SET $12 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $12 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $5                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $-1                                                                                                                                                              ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            CONST 252645135                                                                                                                                                            ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHR_U                                                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 65535                                                                                                                                                                ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            CONST 2                                                                                                                                                                    ; stack_depth = 2
            SHR_U                                                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            CONST 858993459                                                                                                                                                            ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            CONST 2                                                                                                                                                                    ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            SHR_U                                                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            CONST 16711935                                                                                                                                                             ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            CALL @func_1                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            CONST -1431655766                                                                                                                                                          ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            CALL @func_1                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            .loop_10_start: ; label = @3                                                                                                                                               ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 128                                                                                                                                                              ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_11_else ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 4
                    CONST 28                                                                                                                                                           ; stack_depth = 5
                    CALL @func_1                                                                                                                                                       ; stack_depth = 5
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 3
                    CONST 6                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 896                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 63                                                                                                                                                           ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 2                                                                                                                                                            ; stack_depth = 5
                    SHL                                                                                                                                                                ; stack_depth = 4
                    CONST 640                                                                                                                                                          ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 14                                                                                                                                                           ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 252                                                                                                                                                          ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 1152                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 22                                                                                                                                                           ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 252                                                                                                                                                          ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 1408                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 4
                    CONST 4                                                                                                                                                            ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 4
                    CONST 63                                                                                                                                                           ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 2                                                                                                                                                            ; stack_depth = 5
                    SHL                                                                                                                                                                ; stack_depth = 4
                    CONST 1664                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 252                                                                                                                                                          ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 1920                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 14                                                                                                                                                           ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 252                                                                                                                                                          ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 2176                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 22                                                                                                                                                           ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 252                                                                                                                                                          ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 2432                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 2
                    CONST 28                                                                                                                                                           ; stack_depth = 3
                    CALL @func_1                                                                                                                                                       ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 8                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 2
                    CONST 6                                                                                                                                                            ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 252                                                                                                                                                          ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 896                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 63                                                                                                                                                           ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 2                                                                                                                                                            ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 640                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 1152                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 22                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 1408                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 12                                                                                                                                                           ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 3
                    CONST 63                                                                                                                                                           ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 2                                                                                                                                                            ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 1664                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 6                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 1920                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 2176                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 22                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 252                                                                                                                                                          ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 2432                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                    CONST 16                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_10_start ; relative depth = 1 entry depth = 0                                                                                                            ; stack_depth = 0
                .if_11_else: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                .if_11_end: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
            .loop_10_end: ; label = @2 entry depth = 0                                                                                                                                 ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 31                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 4
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 5
            CONST 31                                                                                                                                                                   ; stack_depth = 6
            CALL @func_1                                                                                                                                                               ; stack_depth = 6
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 5
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 5
            XOR                                                                                                                                                                        ; stack_depth = 4
            CONST -1431655766                                                                                                                                                          ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 16711935                                                                                                                                                             ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 858993459                                                                                                                                                            ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 65535                                                                                                                                                                ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 252645135                                                                                                                                                            ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $12 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $12 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 2944                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 3                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                   ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2945                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 2, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2946                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2947                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2948                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 7                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2949                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 6                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2950                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 2951                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $8                                                                                                                                                               ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 1
    CONST 272                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $12 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $12 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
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
    u32[1]= 2992

@global_1:
    u32[1]= 2688

@global_2:
    u32[1]= 2752

@global_3:
    u32[1]= 2944

@global_4:
    u32[1]= 0

@global_5:
    u32[1]= 0

@global_6:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[228]= 0

@data_0:
;pos=256
    u8[79]= 56 48 40 32 24 16 8 0 57 49 41 33 25 17 9 1 58 50 42 34 26 18 10 2 59 51 43 35 62 54 46 38 30 22 14 6 61 53 45 37 29 21 13 5 60 52 44 36 28 20 12 4 27 19 11 3 0 0 0 0 0 0 0 0 128 0 64 0 32 0 16 0 8 0 4 0 2 0 1

@dummy_1:
    u8[49]= 0

@data_1:
;pos=384
    u8[16]= 1 2 4 6 8 10 12 14 15 17 19 21 23 25 27 28

@dummy_2:
    u8[48]= 0

@data_2:
;pos=448
    u8[48]= 13 16 10 23 0 4 2 27 14 5 20 9 22 18 11 3 25 7 15 6 26 19 12 1 40 51 30 36 46 54 29 39 50 44 32 47 43 48 38 55 33 52 45 41 49 35 28 31

@dummy_3:
    u8[18]= 0

@data_3:
;pos=514
    u8[91]= 128 0 0 0 64 0 0 0 32 0 0 0 16 0 0 0 8 0 0 0 4 0 0 0 2 0 0 0 1 0 0 128 0 0 0 64 0 0 0 32 0 0 0 16 0 0 0 8 0 0 0 4 0 0 0 2 0 0 0 1 0 0 128 0 0 0 64 0 0 0 32 0 0 0 16 0 0 0 8 0 0 0 4 0 0 0 2 0 0 0 1

@dummy_4:
    u8[37]= 0

@data_4:
;pos=642
    u8[1120]= 32 0 2 0 32 4 2 8 0 4 0 0 0 0 0 8 0 0 2 8 0 4 2 8 32 0 0 8 32 4 2 8 32 4 0 0 32 0 0 0 0 0 2 0 0 4 2 0 0 0 0 0 0 4 2 0 32 4 2 8 0 0 0 8 0 4 2 8 32 0 2 0 32 0 0 8 0 4 2 0 0 4 0 0 32 4 0 8 32 4 2 0 32 0 0 0 32 4 0 8 0 0 2 8 0 0 2 8 32 4 0 8 32 0 2 0 0 0 0 0 0 4 0 8 32 0 0 0 0 4 0 8 32 0 0 0 32 0 2 8 0 4 2 8 0 4 2 0 32 4 2 0 32 4 2 0 0 0 2 0 32 0 0 0 0 4 0 8 0 4 0 0 32 0 0 8 32 4 2 8 0 0 2 8 32 0 0 8 32 4 2 8 0 0 2 0 0 4 2 8 32 4 0 0 32 4 0 8 32 0 0 0 0 0 2 0 0 0 2 8 32 4 0 0 0 0 2 8 32 0 0 0 32 4 0 8 0 0 2 0 0 4 0 8 0 4 0 8 0 0 2 0 32 0 0 1 0 0 0 1 8 2 0 0 8 2 0 1 0 66 0 0 8 0 0 1 0 0 0 0 0 64 0 0 8 2 0 1 8 64 0 0 8 0 0 1 0 2 0 1 8 64 0 1 0 66 0 0 8 66 0 1 8 0 0 0 0 64 0 0 0 2 0 0 8 64 0 0 8 64 0 0 0 0 0 1 0 64 0 1 8 66 0 1 8 66 0 1 0 2 0 0 8 66 0 1 0 64 0 0 0 0 0 0 0 66 0 1 8 2 0 0 0 2 0 0 0 66 0 1 8 0 0 0 8 0 0 1 0 66 0 1 0 0 0 0 0 2 0 0 0 64 0 0 8 2 0 1 0 66 0 1 8 64 0 1 0 2 0 0 0 64 0 0 8 66 0 1 8 2 0 1 8 64 0 1 0 0 0 0 0 2 0 0 8 66 0 1 8 66 0 1 8 0 0 0 0 66 0 1 8 66 0 0 8 2 0 0 0 0 0 0 8 64 0 0 0 66 0 1 8 0 0 1 0 2 0 1 0 64 0 0 8 0 0 0 0 0 0 0 8 64 0 1 8 2 0 1 0 64 8 2 0 0 0 2 2 8 0 0 0 0 8 0 2 8 0 2 0 8 0 0 0 0 8 2 2 0 0 2 0 8 8 0 2 0 8 0 0 8 8 0 0 8 0 0 2 0 8 2 2 8 8 0 2 0 0 0 2 8 8 2 0 0 0 0 0 8 8 0 0 0 0 2 2 8 0 2 0 0 0 2 2 0 0 0 2 8 8 0 2 8 8 2 2 0 8 2 0 8 0 2 2 0 0 0 2 0 8 2 0 8 8 0 0 0 8 2 2 8 0 2 0 0 0 0 0 8 0 2 2 8 0 0 0 8 8 0 2 0 8 2 0 0 0 0 2 0 0 2 2 8 0 2 0 8 0 0 0 0 0 2 0 0 8 0 2 0 8 2 2 8 0 2 0 8 8 0 0 8 0 2 0 0 0 0 0 0 8 0 2 8 8 2 0 8 0 0 2 0 0 0 0 8 8 2 2 8 8 0 0 0 8 2 2 0 0 2 2 0 8 0 0 8 0 0 2 8 8 2 0 8 8 2 0 0 0 0 2 8 8 2 2 0 8 0 0 0 8 0 2 8 0 2 2 0 0 4 1 1 0 0 0 0 0 0 1 0 4 4 1 1 4 0 1 1 4 4 1 0 4 0 0 0 0 0 1 0 0 4 0 0 0 4 1 1 4 4 1 1 0 4 0 0 4 4 0 1 4 0 1 1 0 0 0 1 4 0 0 0 4 4 0 0 0 4 0 1 0 4 0 1 0 4 1 0 0 4 1 0 0 0 1 1 0 0 1 1 4 4 0 1 4 0 1 0 4 0 0 1 4 0 0 1 4 0 1 0 0 0 0 0 4 4 0 0 4 4 1 0 0 0 0 1 0 0 1 0 4 4 1 1 4 0 0 0 0 0 1 1 0 4 1 1 0 0 0 1 0 0 0 1 0 4 0 0 4 0 1 1 0 0 1 0 0 4 1 0 4 0 0 1 0 4 0 0 4 0 0 0 4 4 0 1 4 4 1 0 4 4 1 1 4 0 1 0 0 0 1 1 4 4 0 1 4 0 0 1 4 4 0 0 4 4 1 0 0 4 1 1 4 4 0 0 0 4 0 1 0 4 0 1 0 0 0 0 4 0 1 0 0 4 1 0 0 0 0 0 4 0 1 1 64 16 0 16 0 16 0 0 0 0 4 0 64 16 4 16 0 0 0 16 64 16 0 16 64 0 0 0 0 0 0 16 64 0 4 0 0 0 4 16 64 16 4 16 0 16 4 0 0 16 4 16 64 16 4 0 0 16 0 0 64 0 0 0 0 0 4 16 64 0 0 16 0 16 0 16 64 16 0 0 0 16 4 0 64 0 4 0 64 0 4 16 0 16 4 16 64 16

@dummy_5:
    u8[10]= 0

@data_5:
;pos=1772
    u8[549]= 64 0 4 16 64 0 0 16 0 16 0 16 64 16 4 0 0 0 4 0 64 16 4 0 0 0 4 0 0 16 4 16 0 16 0 0 64 0 0 0 64 0 4 16 0 16 0 0 64 16 4 0 0 16 0 16 64 0 0 0 64 0 0 16 0 0 4 16 64 0 4 16 0 0 0 16 0 0 4 0 64 16 0 16 0 0 0 0 64 16 4 16 64 0 4 0 64 0 0 16 0 0 4 16 0 16 0 16 64 16 0 16 0 0 0 0 64 16 4 16 0 16 4 0 0 16 4 0 64 16 0 0 64 16 0 0 64 0 4 0 0 0 0 16 0 16 4 16 16 0 0 32 0 0 64 32 0 64 0 0 16 64 64 32 0 0 64 32 16 0 0 0 16 64 64 32 0 0 64 0 0 64 0 32 16 64 64 0 0 0 64 0 16 0 0 32 16 0 64 0 0 64 0 32 0 0 0 32 16 64 0 0 0 0 0 0 16 0 64 0 16 64 0 32 0 64 0 0 0 64 64 0 16 64 0 32 16 0 0 0 16 0 64 32 16 0 64 32 0 0 0 0 16 64 64 0 0 64 64 32 16 64 0 0 0 64 64 0 0 64 64 32 0 0 0 32 0 64 0 32 16 0 0 0 16 0 64 32 0 64 64 0 16 64 64 32 0 0 64 0 16 64 0 0 16 0 0 32 0 0 64 0 0 64 0 32 0 0 0 32 16 64 0 0 16 0 0 32 16 64 64 32 0 64 64 0 0 0 64 32 16 64 64 0 0 64 64 32 0 0 0 0 16 0 64 32 16 0 0 0 0 64 0 0 0 0 64 32 16 64 64 0 0 64 0 0 16 0 64 0 16 64 0 32 0 0 0 0 0 64 64 32 0 0 0 32 16 0 64 0 16 64 0 32 1 32 128 0 129 32 0 0 129 32 0 0 128 0 0 0 128 32 128 0 129 0 128 0 1 0 128 0 1 32 0 0 0 0 0 0 0 32 128 0 0 32 128 0 129 32 128 0 129 0 0 0 0 0 0 0 128 0 128 0 1 0 128 0 1 0 0 0 0 32 0 0 0 0 128 0 1 32 128 0 128 0 0 0 0 0 128 0 1 32 0 0 128 32 0 0 129 0 128 0 1 0 0 0 128 32 0 0 128 0 128 0 0 32 0 0 128 32 128 0 129 32 128 0 129 0 0 0 128 0 128 0 1 0 128 0 0 32 128 0 129 32 128 0 129

@dummy_6:
    u8[12]= 0

@data_6:
;pos=2333
    u8[354]= 32 128 0 128 32 0 0 128 0 128 0 129 0 128 0 1 0 0 0 1 32 128 0 129 32 0 0 129 32 0 0 128 0 0 0 129 32 128 0 129 0 0 0 1 0 0 0 0 32 0 0 1 0 128 0 1 32 0 0 128 32 128 0 129 0 128 0 1 32 0 0 128 32 0 0 0 0 128 0 1 32 128 0 128 0 0 0 0 0 128 0 0 32 0 0 128 32 128 0 32 128 16 128 0 128 0 128 0 128 0 0 32 128 16 0 0 0 16 0 32 0 0 0 32 0 16 128 32 128 0 128 32 0 0 128 32 128 16 128 0 128 16 128 0 0 0 128 0 128 0 128 0 0 16 0 32 0 0 0 32 0 16 128 0 128 16 0 32 0 16 0 32 128 0 128 0 0 0 0 0 0 0 128 0 128 0 0 32 128 16 0 0 0 16 128 32 0 16 0 32 0 0 128 0 0 0 0 0 128 16 0 32 128 0 0 0 128 16 128 0 0 16 128 32 128 0 0 0 0 0 0 32 128 16 0 32 0 16 128 0 0 16 0 32 128 0 128 0 0 16 128 0 128 16 128 0 128 0 0 0 0 16 128 0 128 0 128 32 0 0 0 32 128 16 128 32 128 16 0 32 0 0 0 0 128 0 0 0 0 0 128 32 128 0 0 0 128 16 128 0 0 16 0 32 0 0 128 32 0 16 0 32 128 0 128 32 0 0 128 32 0 16 0 0 128 16 0 0 0 0 0 0 128 0 128 32 128 0 0 0 0 0 128 32 0 16 128 32 128 16 128 0 128 16

@dummy_7:
    u8[1]= 0

@data_7:
;pos=2688
    u8[32]= 21 135 185 105 110 132 146 231 225 45 146 19 138 13 31 42 43 135 184 109 27 69 99 68 119 3 147 103 42 162 54 82

@dummy_8:
    u8[32]= 0

@data_8:
;pos=2752
    u8[8]= 1 35 69 103 137 171 205 231

@dummy_9:
    u8[62776]= 0 ;2760

;end of data pos=65536