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
    CONST 0 ; 0/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/11 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/11 local                                                                                                                                                              ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 256                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $8                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $10 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $10 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 1
        CONST 20                                                                                                                                                                       ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 320                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 4
            CONST 1                                                                                                                                                                    ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            CALL @select                                                                                                                                                               ; stack_depth = 4
            SEEK_SP -2 ; Adjust stack after select                                                                                                                                     ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 0                                                                                                                                                                            ; stack_depth = 4
    GT_S                                                                                                                                                                               ; stack_depth = 3
    CALL @select                                                                                                                                                                       ; stack_depth = 3
    SEEK_SP -2 ; Adjust stack after select                                                                                                                                             ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    .loop_1_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        JZ .if_1_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $5                                                                                                                                                               ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $7                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            .loop_2_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                EQ                                                                                                                                                                     ; stack_depth = 1
                JZ .if_2_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    .loop_3_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $5                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        NE                                                                                                                                                             ; stack_depth = 1
                        JZ .if_3_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            CONST 0                                                                                                                                                    ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            LOCAL_SET $3                                                                                                                                               ; stack_depth = 0
                            .loop_4_start: ; label = @7                                                                                                                                ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 4                                                                                                                                                ; stack_depth = 2
                                NE                                                                                                                                                     ; stack_depth = 1
                                JZ .if_4_else ; label = @8                                                                                                                             ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $4                                                                                                                                       ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_TEE $6                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $6                                                                                                                                       ; stack_depth = 2
                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                           ; stack_depth = 2
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 3
                                    LOCAL_GET $3                                                                                                                                       ; stack_depth = 4
                                    CONST 20                                                                                                                                           ; stack_depth = 5
                                    DIV                                                                                                                                                ; stack_depth = 4
                                    CONST -20                                                                                                                                          ; stack_depth = 5
                                    MUL                                                                                                                                                ; stack_depth = 4
                                    ADD                                                                                                                                                ; stack_depth = 3
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 4
                                    ADD                                                                                                                                                ; stack_depth = 3
                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                           ; stack_depth = 3
                                    XOR                                                                                                                                                ; stack_depth = 2
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                          ; stack_depth = 0
                                    LOCAL_GET $3                                                                                                                                       ; stack_depth = 1
                                    CONST 1                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_SET $3                                                                                                                                       ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    CONST 1                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 0
                                    JMP .loop_4_start ; relative depth = 1 entry depth = 0                                                                                             ; stack_depth = 0
                                .if_4_else: ; label = @7 entry depth = 0                                                                                                               ; stack_depth = 0
                                .if_4_end: ; label = @7 entry depth = 0                                                                                                                ; stack_depth = 0
                            .loop_4_end: ; label = @6 entry depth = 0                                                                                                                  ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $2                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $4                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $4                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $5                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $5                                                                                                                                               ; stack_depth = 0
                            JMP .loop_3_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_3_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        .if_3_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                    .loop_3_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    CONST 0                                                                                                                                                            ; stack_depth = 1
                    LOCAL_SET $5                                                                                                                                                       ; stack_depth = 0
                    CONST @global_0                                                                                                                                                    ; stack_depth = 1
                    LOAD32 ; global.get 0                                                                                                                                              ; stack_depth = 1
                    CONST 16                                                                                                                                                           ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $9                                                                                                                                                       ; stack_depth = 0
                    .loop_5_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $5                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        NE                                                                                                                                                             ; stack_depth = 1
                        JZ .if_5_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            CONST 0                                                                                                                                                    ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            CONST 256                                                                                                                                                  ; stack_depth = 1
                            LOCAL_SET $6                                                                                                                                               ; stack_depth = 0
                            .loop_6_start: ; label = @7                                                                                                                                ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 4                                                                                                                                                ; stack_depth = 2
                                EQ                                                                                                                                                     ; stack_depth = 1
                                JZ .if_6_else ; label = @8                                                                                                                             ; stack_depth = 0
                                    .block_0_start: ; label = @9                                                                                                                       ; stack_depth = 0
                                        CONST 0                                                                                                                                        ; stack_depth = 1
                                        LOCAL_SET $3                                                                                                                                   ; stack_depth = 0
                                        LOCAL_GET $9                                                                                                                                   ; stack_depth = 1
                                        CONST 12                                                                                                                                       ; stack_depth = 2
                                        ADD                                                                                                                                            ; stack_depth = 1
                                        LOCAL_SET $2                                                                                                                                   ; stack_depth = 0
                                        .loop_7_start: ; label = @10                                                                                                                   ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            CONST 16                                                                                                                                   ; stack_depth = 2
                                            EQ                                                                                                                                         ; stack_depth = 1
                                            JIF .block_0_end ; relative depth = 1 entry depth = 0                                                                                      ; stack_depth = 0
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 2
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                   ; stack_depth = 2
                                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                  ; stack_depth = 0
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 1
                                            CONST 1                                                                                                                                    ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $2                                                                                                                               ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            CONST 4                                                                                                                                    ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $3                                                                                                                               ; stack_depth = 0
                                            JMP .loop_7_start ; relative depth = 0 entry depth = 0                                                                                     ; stack_depth = 0
                                        .loop_7_end: ; label = @9 entry depth = 0                                                                                                      ; stack_depth = 0
                                        EXIT ; Unreachable                                                                                                                             ; stack_depth = 0
                                    .block_0_end: ; label = @8 entry depth = 0                                                                                                         ; stack_depth = 0
                                    JMP .if_6_end ; Jumping over else                                                                                                                  ; stack_depth = 0
                                .if_6_else: ; label = @8 entry depth = 0                                                                                                               ; stack_depth = 0
                                    CONST 0                                                                                                                                            ; stack_depth = 1
                                    LOCAL_SET $3                                                                                                                                       ; stack_depth = 0
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 1
                                    LOCAL_SET $2                                                                                                                                       ; stack_depth = 0
                                    CONST 0                                                                                                                                            ; stack_depth = 1
                                    LOCAL_SET $4                                                                                                                                       ; stack_depth = 0
                                    .loop_8_start: ; label = @9                                                                                                                        ; stack_depth = 0
                                        LOCAL_GET $3                                                                                                                                   ; stack_depth = 1
                                        CONST 4                                                                                                                                        ; stack_depth = 2
                                        NE                                                                                                                                             ; stack_depth = 1
                                        JZ .if_7_else ; label = @10                                                                                                                    ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $6                                                                                                                               ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                   ; stack_depth = 1
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 2
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                   ; stack_depth = 2
                                            CONST 30                                                                                                                                   ; stack_depth = 3
                                            SHL                                                                                                                                        ; stack_depth = 2
                                            CONST 24                                                                                                                                   ; stack_depth = 3
                                            SHR_S                                                                                                                                      ; stack_depth = 2
                                            CONST 7                                                                                                                                    ; stack_depth = 3
                                            SHR_U                                                                                                                                      ; stack_depth = 2
                                            AND                                                                                                                                        ; stack_depth = 1
                                            CONST 15                                                                                                                                   ; stack_depth = 2
                                            AND                                                                                                                                        ; stack_depth = 1
                                            LOCAL_GET $4                                                                                                                               ; stack_depth = 2
                                            XOR                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $4                                                                                                                               ; stack_depth = 0
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 1
                                            CONST 4                                                                                                                                    ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $2                                                                                                                               ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            CONST 1                                                                                                                                    ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $3                                                                                                                               ; stack_depth = 0
                                            JMP .loop_8_start ; relative depth = 1 entry depth = 0                                                                                     ; stack_depth = 0
                                        .if_7_else: ; label = @9 entry depth = 0                                                                                                       ; stack_depth = 0
                                        .if_7_end: ; label = @9 entry depth = 0                                                                                                        ; stack_depth = 0
                                    .loop_8_end: ; label = @8 entry depth = 0                                                                                                          ; stack_depth = 0
                                    LOCAL_GET $9                                                                                                                                       ; stack_depth = 1
                                    CONST 12                                                                                                                                           ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_GET $4                                                                                                                                       ; stack_depth = 2
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                          ; stack_depth = 0
                                    LOCAL_GET $6                                                                                                                                       ; stack_depth = 1
                                    CONST 4                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_SET $6                                                                                                                                       ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    CONST 1                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 0
                                    JMP .loop_6_start ; relative depth = 1 entry depth = 0                                                                                             ; stack_depth = 0
                                .if_6_end: ; label = @7 entry depth = 0                                                                                                                ; stack_depth = 0
                            .loop_6_end: ; label = @6 entry depth = 0                                                                                                                  ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $5                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $5                                                                                                                                               ; stack_depth = 0
                            JMP .loop_5_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_5_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        .if_5_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                    .loop_5_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    CONST 16                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $10 ; Pop value into temp local                                                                                                                          ; stack_depth = 0
                    CONST @global_0 ; Push global address                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $10 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; global.set 0                                                                                                                                             ; stack_depth = 0
                    JMP .if_2_end ; Jumping over else                                                                                                                                  ; stack_depth = 0
                .if_2_else: ; label = @4 entry depth = 0                                                                                                                               ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 252                                                                                                                                                          ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 3                                                                                                                                                            ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    OR                                                                                                                                                                 ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 344                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 4
                    CONST 1                                                                                                                                                            ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CALL @select                                                                                                                                                       ; stack_depth = 4
                    SEEK_SP -2 ; Adjust stack after select                                                                                                                             ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_2_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_2_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_1_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
        .if_1_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        CONST 1234567890                                                                                                                                                               ; stack_depth = 1
    .loop_1_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 1
    SEEK_SP -1 ; DROP                                                                                                                                                                  ; stack_depth = 0
    CONST 1234567890                                                                                                                                                                   ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 384

@global_1:
    u32[1]= 320

@global_2:
    u32[1]= 344

@global_3:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[240]= 0

@data_0:
;pos=256
    u8[16]= 4 1 2 2 8 6 5 6 11 14 10 9 2 2 15 11

@dummy_1:
    u8[48]= 0

@data_1:
;pos=320
    u8[24]= 248 18 126 0 0 0 108 126 129 147 165 183 201 218 236 254 17 50 83 116 149 182 215 248

@dummy_2:
    u8[65192]= 0 ;344

;end of data pos=65536