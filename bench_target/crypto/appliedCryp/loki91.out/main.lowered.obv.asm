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
    CONST 0 ; 0/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/5 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $4 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $4 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $-2                                                                                                                                                                      ; stack_depth = 2
    CONST 4095                                                                                                                                                                         ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    CALL @func_3                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    CONST 4095                                                                                                                                                                         ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    CALL @func_3                                                                                                                                                                       ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHR_U                                                                                                                                                                              ; stack_depth = 3
    CONST 4095                                                                                                                                                                         ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    CALL @func_3                                                                                                                                                                       ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHR_S                                                                                                                                                                              ; stack_depth = 4
    OR                                                                                                                                                                                 ; stack_depth = 3
    CONST 4095                                                                                                                                                                         ; stack_depth = 4
    AND                                                                                                                                                                                ; stack_depth = 3
    CALL @func_3                                                                                                                                                                       ; stack_depth = 3
    CONST 24                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    OR                                                                                                                                                                                 ; stack_depth = 2
    LOCAL_SET $4 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $4 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    CONST -2147483648                                                                                                                                                                  ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 32                                                                                                                                                                       ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            SHR_U                                                                                                                                                                      ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            JZ .if_1_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 2
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 3
                OR                                                                                                                                                                     ; stack_depth = 2
                LOCAL_TEE $3                                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
            .if_1_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_1_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-2                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SHR_S                                                                                                                                                                      ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $4 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $4 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_1:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 16                                                                                                                                                                           ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            CONST 17                                                                                                                                                                   ; stack_depth = 2
            SHR_S                                                                                                                                                                      ; stack_depth = 1
            LOCAL_SET $-2                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            CONST 0                                                                                                                                                                    ; stack_depth = 3
            LOCAL_GET $-3                                                                                                                                                              ; stack_depth = 4
            CONST 17                                                                                                                                                                   ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            CONST 16                                                                                                                                                                   ; stack_depth = 5
            SHR_S                                                                                                                                                                      ; stack_depth = 4
            CONST 255                                                                                                                                                                  ; stack_depth = 5
            GT_S                                                                                                                                                                       ; stack_depth = 4
            CALL @select                                                                                                                                                               ; stack_depth = 4
            SEEK_SP -2 ; Adjust stack after select                                                                                                                                     ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-3                                                                                                                                                              ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHR_S                                                                                                                                                                      ; stack_depth = 1
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 1
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@entry:
    CONST 0 ; 0/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/6 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST -64                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $5 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $5 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    CONST 452                                                                                                                                                                          ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    CONST 448                                                                                                                                                                          ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 1
    LOCAL_SET $2                                                                                                                                                                       ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 1
        CONST 15                                                                                                                                                                       ; stack_depth = 2
        LE_U                                                                                                                                                                           ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 12                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 12                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            SHR_S                                                                                                                                                                      ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 12                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            SHR_S                                                                                                                                                                      ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 13                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 19                                                                                                                                                                   ; stack_depth = 3
            SHR_S                                                                                                                                                                      ; stack_depth = 2
            OR                                                                                                                                                                         ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 13                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 19                                                                                                                                                                   ; stack_depth = 3
            SHR_S                                                                                                                                                                      ; stack_depth = 2
            OR                                                                                                                                                                         ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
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
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            CONST 476                                                                                                                                                                  ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST 472                                                                                                                                                                  ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            .loop_2_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                CONST 15                                                                                                                                                               ; stack_depth = 2
                LE_U                                                                                                                                                                   ; stack_depth = 1
                JZ .if_2_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    CALL @func_0                                                                                                                                                       ; stack_depth = 2
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    CALL @func_0                                                                                                                                                       ; stack_depth = 2
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_2_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_2_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_2_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            CONST 476                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 472                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_1_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            CONST -64                                                                                                                                                                  ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $5 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $5 ; Restore Value                                                                                                                                               ; stack_depth = 2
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
@func_3:
    CONST 0 ; 0/4 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/4 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/4 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/4 local                                                                                                                                                                ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    SHR_U                                                                                                                                                                              ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 3                                                                                                                                                                            ; stack_depth = 3
    AND                                                                                                                                                                                ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    CONST 17                                                                                                                                                                           ; stack_depth = 2
    MUL                                                                                                                                                                                ; stack_depth = 1
    CONST -1                                                                                                                                                                           ; stack_depth = 2
    XOR                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    CONST 2                                                                                                                                                                            ; stack_depth = 3
    SHR_U                                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 255                                                                                                                                                                          ; stack_depth = 2
    AND                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 2                                                                                                                                                                            ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    CONST 322                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD16_S ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                        ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 320                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD16_S ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                        ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        CONST 16                                                                                                                                                                       ; stack_depth = 1
        LOCAL_SET $2                                                                                                                                                                   ; stack_depth = 0
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JIF .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            JZ .if_0_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                SHL                                                                                                                                                                    ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                SHR_S                                                                                                                                                                  ; stack_depth = 1
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 2
                CONST 16                                                                                                                                                               ; stack_depth = 3
                SHL                                                                                                                                                                    ; stack_depth = 2
                CONST 16                                                                                                                                                               ; stack_depth = 3
                SHR_S                                                                                                                                                                  ; stack_depth = 2
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 3
                CALL @func_1                                                                                                                                                           ; stack_depth = 3
                SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                ; stack_depth = 1
                JMP .if_0_end ; Jumping over else                                                                                                                                      ; stack_depth = 1
            .if_0_else: ; label = @3 entry depth = 0                                                                                                                                   ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
            .if_0_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            CONST 17                                                                                                                                                                   ; stack_depth = 2
            SHR_S                                                                                                                                                                      ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            SHR_S                                                                                                                                                                      ; stack_depth = 1
            LOCAL_TEE $-1                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CALL @func_1                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -2 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                    ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                                     ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
        EXIT ; Unreachable                                                                                                                                                             ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SHL                                                                                                                                                                                ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SHR_S                                                                                                                                                                              ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 512

@global_1:
    u32[1]= 448

@global_2:
    u32[1]= 472

@global_3:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[240]= 0

@data_0:
;pos=256
    u8[31]= 31 23 15 7 30 22 14 6 29 21 13 5 28 20 12 4 27 19 11 3 26 18 10 2 25 17 9 1 24 16 8

@dummy_1:
    u8[33]= 0

@data_1:
;pos=320
    u8[63]= 119 1 31 0 123 1 31 0 135 1 31 0 139 1 31 0 141 1 31 0 159 1 31 0 163 1 31 0 169 1 31 0 177 1 31 0 189 1 31 0 195 1 31 0 207 1 31 0 215 1 31 0 221 1 31 0 231 1 31 0 243 1 31

@dummy_2:
    u8[65]= 0

@data_2:
;pos=448
    u8[8]= 1 35 69 103 137 171 205 239

@dummy_3:
    u8[16]= 0

@data_3:
;pos=472
    u8[8]= 1 35 69 103 137 171 205 231

@dummy_4:
    u8[65056]= 0 ;480

;end of data pos=65536