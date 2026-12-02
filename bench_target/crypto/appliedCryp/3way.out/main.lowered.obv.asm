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
    CONST 0 ; 0/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/15 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/15 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/15 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 12/15 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 13/15 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 14/15 local                                                                                                                                                              ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SHR_S                                                                                                                                                                              ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    SHL                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $12                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 16                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    LOCAL_TEE $9                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 5
    CONST 4                                                                                                                                                                            ; stack_depth = 6
    ADD                                                                                                                                                                                ; stack_depth = 5
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                          ; stack_depth = 5
    LOCAL_TEE $1                                                                                                                                                                       ; stack_depth = 5
    CONST 16                                                                                                                                                                           ; stack_depth = 6
    SHL                                                                                                                                                                                ; stack_depth = 5
    LOCAL_TEE $5                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 6
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 6
    LOCAL_TEE $2                                                                                                                                                                       ; stack_depth = 6
    CONST 16                                                                                                                                                                           ; stack_depth = 7
    SHR_S                                                                                                                                                                              ; stack_depth = 6
    LOCAL_TEE $6                                                                                                                                                                       ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    CONST 16                                                                                                                                                                           ; stack_depth = 8
    SHL                                                                                                                                                                                ; stack_depth = 7
    LOCAL_TEE $7                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 7
    CONST 24                                                                                                                                                                           ; stack_depth = 8
    SHR_S                                                                                                                                                                              ; stack_depth = 7
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 7
    XOR                                                                                                                                                                                ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    CONST 8                                                                                                                                                                            ; stack_depth = 7
    SHL                                                                                                                                                                                ; stack_depth = 6
    LOCAL_TEE $10                                                                                                                                                                      ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    CONST 8                                                                                                                                                                            ; stack_depth = 7
    SHR_S                                                                                                                                                                              ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    CONST 16                                                                                                                                                                           ; stack_depth = 7
    SHR_S                                                                                                                                                                              ; stack_depth = 6
    LOCAL_TEE $8                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 6
    CONST 24                                                                                                                                                                           ; stack_depth = 7
    SHR_S                                                                                                                                                                              ; stack_depth = 6
    LOCAL_TEE $11                                                                                                                                                                      ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 5
    CONST 24                                                                                                                                                                           ; stack_depth = 6
    SHL                                                                                                                                                                                ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_SET $14 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $14 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 24                                                                                                                                                                           ; stack_depth = 3
    SHR_S                                                                                                                                                                              ; stack_depth = 2
    LOCAL_TEE $13                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 3
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 4
    CONST 8                                                                                                                                                                            ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 4
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 5
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 6
    XOR                                                                                                                                                                                ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 5
    CONST 8                                                                                                                                                                            ; stack_depth = 6
    SHR_S                                                                                                                                                                              ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 5
    XOR                                                                                                                                                                                ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $8                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $1                                                                                                                                                                       ; stack_depth = 4
    CONST 24                                                                                                                                                                           ; stack_depth = 5
    SHL                                                                                                                                                                                ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $9                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 4
    XOR                                                                                                                                                                                ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_SET $14 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 4 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $14 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 2
    LOCAL_GET $6                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 3
    CONST 24                                                                                                                                                                           ; stack_depth = 4
    SHL                                                                                                                                                                                ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $7                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $8                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $11                                                                                                                                                                      ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $9                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $12                                                                                                                                                                      ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 3
    CONST 8                                                                                                                                                                            ; stack_depth = 4
    SHR_S                                                                                                                                                                              ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $3                                                                                                                                                                       ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    LOCAL_GET $13                                                                                                                                                                      ; stack_depth = 3
    XOR                                                                                                                                                                                ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_1:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 48                                                                                                                                                                       ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 1
            CONST 69649                                                                                                                                                                ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 3
            CONST 32768                                                                                                                                                                ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CALL @select                                                                                                                                                               ; stack_depth = 3
            SEEK_SP -2 ; Adjust stack after select                                                                                                                                     ; stack_depth = 1
            LOCAL_SET $-2                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
    .loop_0_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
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
    CONST 128                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $9                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $10 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $10 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 3
    CONST 0                                                                                                                                                                            ; stack_depth = 4
    GT_S                                                                                                                                                                               ; stack_depth = 3
    CALL @select                                                                                                                                                                       ; stack_depth = 3
    SEEK_SP -2 ; Adjust stack after select                                                                                                                                             ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    .loop_0_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $4                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $9                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            CONST 260                                                                                                                                                                  ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 20                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            CONST 264                                                                                                                                                                  ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 12                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            CALL @func_0                                                                                                                                                               ; stack_depth = 1
            SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $5                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $6                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $7                                                                                                                                                               ; stack_depth = 0
            CONST 32                                                                                                                                                                   ; stack_depth = 1
            LOCAL_SET $8                                                                                                                                                               ; stack_depth = 0
            .loop_1_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $8                                                                                                                                                           ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    OR                                                                                                                                                                 ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    OR                                                                                                                                                                 ; stack_depth = 1
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    OR                                                                                                                                                                 ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $8                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SHR_S                                                                                                                                                              ; stack_depth = 1
                    LOCAL_SET $5                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SHR_S                                                                                                                                                              ; stack_depth = 1
                    LOCAL_SET $6                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SHR_S                                                                                                                                                              ; stack_depth = 1
                    LOCAL_SET $7                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_1_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_1_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 2827                                                                                                                                                                 ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 2
            CALL @func_1                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            CONST 45489                                                                                                                                                                ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 72                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CALL @func_1                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            .loop_2_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 1
                LOCAL_SET $1                                                                                                                                                           ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 44                                                                                                                                                               ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_2_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    CONST 320                                                                                                                                                          ; stack_depth = 1
                    CONST 320                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 4
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    CONST 16                                                                                                                                                           ; stack_depth = 5
                    SHL                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 324                                                                                                                                                          ; stack_depth = 1
                    CONST 324                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    CONST 4                                                                                                                                                            ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                          ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 328                                                                                                                                                          ; stack_depth = 1
                    CONST 328                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 4
                    CONST 8                                                                                                                                                            ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 320                                                                                                                                                          ; stack_depth = 1
                    CALL @func_0                                                                                                                                                       ; stack_depth = 1
                    SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                            ; stack_depth = 0
                    CONST 320                                                                                                                                                          ; stack_depth = 1
                    CONST 320                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    CONST 10                                                                                                                                                           ; stack_depth = 3
                    SHR_S                                                                                                                                                              ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    CONST 22                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 328                                                                                                                                                          ; stack_depth = 1
                    CONST 328                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    CONST 31                                                                                                                                                           ; stack_depth = 4
                    SHR_S                                                                                                                                                              ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 328                                                                                                                                                          ; stack_depth = 1
                    CONST 328                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    CONST 320                                                                                                                                                          ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 3
                    CONST 324                                                                                                                                                          ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 4
                    CONST -1                                                                                                                                                           ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 324                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 4
                    CONST -1                                                                                                                                                           ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 320                                                                                                                                                          ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 4
                    CONST -1                                                                                                                                                           ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    OR                                                                                                                                                                 ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 320                                                                                                                                                          ; stack_depth = 1
                    CONST 320                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    SHL                                                                                                                                                                ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    CONST 31                                                                                                                                                           ; stack_depth = 4
                    SHR_S                                                                                                                                                              ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    CONST 328                                                                                                                                                          ; stack_depth = 1
                    CONST 328                                                                                                                                                          ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 2
                    CONST 10                                                                                                                                                           ; stack_depth = 3
                    SHR_S                                                                                                                                                              ; stack_depth = 2
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 3
                    CONST 22                                                                                                                                                           ; stack_depth = 4
                    SHL                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_2_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_2_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_2_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            CONST 320                                                                                                                                                                  ; stack_depth = 1
            CONST 320                                                                                                                                                                  ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 68                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 324                                                                                                                                                                  ; stack_depth = 1
            CONST 324                                                                                                                                                                  ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 328                                                                                                                                                                  ; stack_depth = 1
            CONST 328                                                                                                                                                                  ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            CONST 8                                                                                                                                                                    ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 320                                                                                                                                                                  ; stack_depth = 1
            CALL @func_0                                                                                                                                                               ; stack_depth = 1
            SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
            LOCAL_GET $9                                                                                                                                                               ; stack_depth = 1
            CONST 128                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $10 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $10 ; Restore Value                                                                                                                                              ; stack_depth = 2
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


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 368

@global_1:
    u32[1]= 256

@global_2:
    u32[1]= 320

@global_3:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[240]= 0

@data_0:
;pos=256
    u8[12]= 255 255 255 255 255 255 255 255 255 255 255 255

@dummy_1:
    u8[65268]= 0 ;268

;end of data pos=65536