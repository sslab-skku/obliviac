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
    CONST 0 ; 0/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/32 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 12/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 13/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 14/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 15/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 16/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 17/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 18/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 19/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 20/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 21/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 22/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 23/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 24/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 25/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 26/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 27/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 28/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 29/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 30/32 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 31/32 local                                                                                                                                                              ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 288                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $31 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $31 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 32                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 20                                                                                                                                                                       ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $4                                                                                                                                                               ; stack_depth = 0
            CONST 384                                                                                                                                                                  ; stack_depth = 1
            LOCAL_SET $19                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 18                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 18, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 17                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 17, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $5                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 12                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 12, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $11                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 11                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 11, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $12                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 10                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 10, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $6                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 9                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 9, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $14                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 8, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $24                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 5                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 5, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $25                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 2                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $15                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 19                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 19, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $26                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 7                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 7, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $27                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $20                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 16, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $16                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 15                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 15, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 14                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 14, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $7                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 13                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 13, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $8                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 6                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 6, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $9                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 4, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $17                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 3                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $10                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_SET $18                                                                                                                                                              ; stack_depth = 0
            .loop_1_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $25                                                                                                                                                          ; stack_depth = 1
                LOCAL_SET $13                                                                                                                                                          ; stack_depth = 0
                LOCAL_GET $24                                                                                                                                                          ; stack_depth = 1
                LOCAL_SET $21                                                                                                                                                          ; stack_depth = 0
                LOCAL_GET $14                                                                                                                                                          ; stack_depth = 1
                LOCAL_SET $25                                                                                                                                                          ; stack_depth = 0
                LOCAL_GET $11                                                                                                                                                          ; stack_depth = 1
                LOCAL_SET $24                                                                                                                                                          ; stack_depth = 0
                LOCAL_GET $4                                                                                                                                                           ; stack_depth = 1
                CONST 280                                                                                                                                                              ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $12                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $11                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $22                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $23                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $18                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 7                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $16                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 6                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 5                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 3                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $9                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $17                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $10                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 1
                    CONST 8                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $20                                                                                                                                                      ; stack_depth = 1
                    CONST 255                                                                                                                                                          ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $28                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $26                                                                                                                                                      ; stack_depth = 1
                    LOCAL_GET $19                                                                                                                                                      ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $29                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 3                                                                                                                                                            ; stack_depth = 2
                    SHR_U                                                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $27                                                                                                                                                      ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $30                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $19                                                                                                                                                      ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $19                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $10                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $15                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $5                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $12                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $6                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $14                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $9                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $15                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $20                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $26                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $11                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $27                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $16                                                                                                                                                      ; stack_depth = 1
                    LOCAL_TEE $11                                                                                                                                                      ; stack_depth = 1
                    CONST 255                                                                                                                                                          ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    CONST 320                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_GET $17                                                                                                                                                      ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $20                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $28                                                                                                                                                      ; stack_depth = 1
                    CONST 320                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_GET $18                                                                                                                                                      ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $16                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $29                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $23                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $7                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $22                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $8                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $9                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $21                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $17                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $30                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $10                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $13                                                                                                                                                      ; stack_depth = 1
                    LOCAL_SET $18                                                                                                                                                      ; stack_depth = 0
                    JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_1_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_1_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $16                                                                                                                                                              ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 287 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 287, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 286 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 286, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $7                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 285 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 285, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 284 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 284, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $9                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 283 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 283, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $17                                                                                                                                                              ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 282 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 282, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $10                                                                                                                                                              ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 281 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 281, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $18                                                                                                                                                              ; stack_depth = 2
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 280 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 280, memory: 0 }                                                                                                ; stack_depth = 0
            JMP .if_0_end ; Jumping over else                                                                                                                                          ; stack_depth = 0
        .if_0_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 2147483646                                                                                                                                                           ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 432                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD16 ; memarg = MemArg { align: 1, max_align: 1, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 12                                                                                                                                                                   ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $4                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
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
    .loop_2_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        JZ .if_2_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            .loop_3_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 140                                                                                                                                                              ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_3_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    CONST 464                                                                                                                                                          ; stack_depth = 1
                    CONST 464                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $7                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $15                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 465                                                                                                                                                          ; stack_depth = 1
                    CONST 465                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $8                                                                                                                                                       ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 466                                                                                                                                                          ; stack_depth = 1
                    CONST 466                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $9                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 1                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $5                                                                                                                                                       ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $9                                                                                                                                                       ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $11                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 467                                                                                                                                                          ; stack_depth = 1
                    CONST 467                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $10                                                                                                                                                      ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $10                                                                                                                                                      ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $22                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 468                                                                                                                                                          ; stack_depth = 1
                    CONST 468                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $5                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 2                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $6                                                                                                                                                       ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $23                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 469                                                                                                                                                          ; stack_depth = 1
                    CONST 469                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $12                                                                                                                                                      ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $12                                                                                                                                                      ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $14                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 470                                                                                                                                                          ; stack_depth = 1
                    CONST 470                                                                                                                                                          ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    LOCAL_TEE $6                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 3                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOCAL_TEE $13                                                                                                                                                      ; stack_depth = 3
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 15                                                                                                                                                           ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 256                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $21                                                                                                                                                      ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 471                                                                                                                                                          ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 1
                    CONST 15                                                                                                                                                           ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $13                                                                                                                                                      ; stack_depth = 2
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    XOR                                                                                                                                                                ; stack_depth = 1
                    CONST 256                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                           ; stack_depth = 1
                    LOCAL_SET $13                                                                                                                                                      ; stack_depth = 0
                    CONST 464                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $15                                                                                                                                                      ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 465                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $10                                                                                                                                                      ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $14                                                                                                                                                      ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 470                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $11                                                                                                                                                      ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 469                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $21                                                                                                                                                      ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 468                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $12                                                                                                                                                      ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $22                                                                                                                                                      ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 467                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $9                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $23                                                                                                                                                      ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 471                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $13                                                                                                                                                      ; stack_depth = 4
                    CONST 4                                                                                                                                                            ; stack_depth = 5
                    SHL                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    CONST 466                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 2
                    CONST 4                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    CONST 24                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    CONST 28                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    OR                                                                                                                                                                 ; stack_depth = 2
                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                          ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_3_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_3_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_3_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_3_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            CONST 464                                                                                                                                                                  ; stack_depth = 1
            CONST 464                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 140                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 140, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 465                                                                                                                                                                  ; stack_depth = 1
            CONST 465                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 140                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 140, memory: 0 }                                                                                                 ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 466                                                                                                                                                                  ; stack_depth = 1
            CONST 466                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 141                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 141, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 467                                                                                                                                                                  ; stack_depth = 1
            CONST 467                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 141                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 141, memory: 0 }                                                                                                 ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 468                                                                                                                                                                  ; stack_depth = 1
            CONST 468                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 142                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 142, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 469                                                                                                                                                                  ; stack_depth = 1
            CONST 469                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 142                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 142, memory: 0 }                                                                                                 ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 470                                                                                                                                                                  ; stack_depth = 1
            CONST 470                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 143                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 143, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 471                                                                                                                                                                  ; stack_depth = 1
            CONST 471                                                                                                                                                                  ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            CONST 15                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 143                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 143, memory: 0 }                                                                                                 ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 256                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 4                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_2_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 288                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $31 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $31 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
        .if_2_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        CONST 1234567890                                                                                                                                                               ; stack_depth = 1
    .loop_2_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 1
    SEEK_SP -1 ; DROP                                                                                                                                                                  ; stack_depth = 0
    CONST 1234567890                                                                                                                                                                   ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 560

@global_1:
    u32[1]= 432

@global_2:
    u32[1]= 464

@global_3:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[240]= 0

@data_0:
;pos=256
    u8[16]= 12 0 15 10 2 11 9 5 8 3 13 7 1 14 6 4

@dummy_1:
    u8[48]= 0

@data_1:
;pos=320
    u8[16]= 12 0 15 10 2 11 9 5 8 3 13 7 1 14 6 4

@dummy_2:
    u8[48]= 0

@data_2:
;pos=384
    u8[35]= 1 2 4 8 16 32 3 6 12 24 48 35 5 10 20 40 19 38 15 30 60 59 53 41 17 34 7 14 28 56 51 37 9 18 36

@dummy_3:
    u8[14]= 0

@data_3:
;pos=433
    u8[1]= 1

@dummy_4:
    u8[30]= 0

@data_4:
;pos=464
    u8[1]= 1

@dummy_5:
    u8[65071]= 0 ;465

;end of data pos=65536