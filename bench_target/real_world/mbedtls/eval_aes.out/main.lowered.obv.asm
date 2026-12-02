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
        CALL @func_2                                                                                                                                                                  ; stack_depth = -1
        RET                                                                                                                                                                           ; stack_depth = -1
    .call_block_0_end:                                                                                                                                                                ; stack_depth = -1
    SEEK_SP -1                                                                                                                                                                        ; stack_depth = -2
    EXIT ; No Matching Call Index in Table                                                                                                                                            ; stack_depth = -2
                                                                                                                                                                                      ; stack_depth = -2
                                                                                                                                                                                      ; stack_depth = -2
@entry:
    CONST 0 ; 0/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 1/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 2/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 3/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 4/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 5/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 6/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 7/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 8/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 9/21 local                                                                                                                                                               ; stack_depth = 0
    CONST 0 ; 10/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 11/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 12/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 13/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 14/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 15/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 16/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 17/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 18/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 19/21 local                                                                                                                                                              ; stack_depth = 0
    CONST 0 ; 20/21 local                                                                                                                                                              ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 288                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $10                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $20 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $20 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 2048                                                                                                                                                                         ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $4                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $20 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $20 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $5                                                                                                                                                                       ; stack_depth = 1
    CONST 10                                                                                                                                                                           ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    CONST 144                                                                                                                                                                          ; stack_depth = 1
    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                           ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    EQ                                                                                                                                                                                 ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            CONST 1024                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            CONST 254                                                                                                                                                                  ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 31                                                                                                                                                                   ; stack_depth = 4
            SHR_S                                                                                                                                                                      ; stack_depth = 3
            CONST 27                                                                                                                                                                   ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 1
            CONST 24                                                                                                                                                                   ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            CONST 31                                                                                                                                                                   ; stack_depth = 2
            SHR_S                                                                                                                                                                      ; stack_depth = 1
            CONST 27                                                                                                                                                                   ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            CONST 254                                                                                                                                                                  ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            XOR                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 2                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            NE                                                                                                                                                                         ; stack_depth = 1
            JIF .loop_0_start ; relative depth = 0 entry depth = 0                                                                                                                     ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
        CONST 192                                                                                                                                                                      ; stack_depth = 1
        CONST 27                                                                                                                                                                       ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 196                                                                                                                                                                      ; stack_depth = 1
        CONST 54                                                                                                                                                                       ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 184                                                                                                                                                                      ; stack_depth = 1
        CONST 64                                                                                                                                                                       ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 188                                                                                                                                                                      ; stack_depth = 1
        CONST 128                                                                                                                                                                      ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 176                                                                                                                                                                      ; stack_depth = 1
        CONST 16                                                                                                                                                                       ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 180                                                                                                                                                                      ; stack_depth = 1
        CONST 32                                                                                                                                                                       ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 168                                                                                                                                                                      ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 172                                                                                                                                                                      ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 160                                                                                                                                                                      ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 164                                                                                                                                                                      ; stack_depth = 1
        CONST 2                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        CONST 208                                                                                                                                                                      ; stack_depth = 1
        CONST 99                                                                                                                                                                       ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        CONST 8755                                                                                                                                                                     ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        CONST 1                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 0
        .loop_1_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 208                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 4
            CONST 2                                                                                                                                                                    ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            SUB                                                                                                                                                                        ; stack_depth = 2
            CONST 2                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            CONST 2044                                                                                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 4
            CONST 7                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 254                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 4
            CONST 7                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 254                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            CONST 7                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 254                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 4
            CONST 7                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            CONST 99                                                                                                                                                                   ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 8656                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            NE                                                                                                                                                                         ; stack_depth = 1
            JIF .loop_1_start ; relative depth = 0 entry depth = 0                                                                                                                     ; stack_depth = 0
        .loop_1_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
        CONST 0                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 0
        CONST 99                                                                                                                                                                       ; stack_depth = 1
        LOCAL_SET $2                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $4                                                                                                                                                                   ; stack_depth = 1
        CONST 44                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 44, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_SET $7                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $4                                                                                                                                                                   ; stack_depth = 1
        CONST 52                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 52, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_SET $8                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $4                                                                                                                                                                   ; stack_depth = 1
        CONST 36                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 36, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_SET $9                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $4                                                                                                                                                                   ; stack_depth = 1
        CONST 56                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_SET $11                                                                                                                                                                  ; stack_depth = 0
        .loop_2_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 2                                                                                                                                                                    ; stack_depth = 2
            SHL                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            CONST 4560                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            CONST 31                                                                                                                                                                   ; stack_depth = 3
            SHR_S                                                                                                                                                                      ; stack_depth = 2
            CONST 27                                                                                                                                                                   ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 1                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 2
            CONST 255                                                                                                                                                                  ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $12                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 5584                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $12                                                                                                                                                              ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 6608                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 7632                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            CONST 0                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 8656                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 1
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 1
            JZ .if_1_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $4                                                                                                                                                           ; stack_depth = 1
                CONST 1024                                                                                                                                                             ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $3                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $4                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 3
                CONST 2                                                                                                                                                                ; stack_depth = 4
                SHL                                                                                                                                                                    ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_TEE $6                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $9                                                                                                                                                           ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                CONST 255                                                                                                                                                              ; stack_depth = 3
                REM_S                                                                                                                                                                  ; stack_depth = 2
                CONST 2                                                                                                                                                                ; stack_depth = 3
                SHL                                                                                                                                                                    ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 1
                CONST 8                                                                                                                                                                ; stack_depth = 2
                SHL                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $11                                                                                                                                                          ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                CONST 255                                                                                                                                                              ; stack_depth = 3
                REM_S                                                                                                                                                                  ; stack_depth = 2
                CONST 2                                                                                                                                                                ; stack_depth = 3
                SHL                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                XOR                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $8                                                                                                                                                           ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                CONST 255                                                                                                                                                              ; stack_depth = 3
                REM_S                                                                                                                                                                  ; stack_depth = 2
                CONST 2                                                                                                                                                                ; stack_depth = 3
                SHL                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                CONST 16                                                                                                                                                               ; stack_depth = 3
                SHL                                                                                                                                                                    ; stack_depth = 2
                XOR                                                                                                                                                                    ; stack_depth = 1
                LOCAL_SET $2                                                                                                                                                           ; stack_depth = 0
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $7                                                                                                                                                           ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                CONST 255                                                                                                                                                              ; stack_depth = 2
                REM_S                                                                                                                                                                  ; stack_depth = 1
                CONST 2                                                                                                                                                                ; stack_depth = 2
                SHL                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 1
                JMP .if_1_end ; Jumping over else                                                                                                                                      ; stack_depth = 1
            .if_1_else: ; label = @3 entry depth = 0                                                                                                                                   ; stack_depth = 1
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 1
            .if_1_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 464                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 1488                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHL                                                                                                                                                                        ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 2512                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            CALL @func_14                                                                                                                                                              ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 3536                                                                                                                                                                 ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            CALL @func_14                                                                                                                                                              ; stack_depth = 3
            SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                                    ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            NE                                                                                                                                                                         ; stack_depth = 1
            JZ .if_2_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $1                                                                                                                                                           ; stack_depth = 1
                CONST 208                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                               ; stack_depth = 1
                LOCAL_SET $2                                                                                                                                                           ; stack_depth = 0
                JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                                 ; stack_depth = 0
            .if_2_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_2_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
        .loop_2_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
        CONST 144                                                                                                                                                                      ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $5                                                                                                                                                                       ; stack_depth = 2
    CONST 8                                                                                                                                                                            ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 2
    LOCAL_SET $20 ; Pop value into temp local                                                                                                                                          ; stack_depth = 1
    CONST 4 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $20 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                         ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $1                                                                                                                                                                       ; stack_depth = 0
    .loop_3_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $5                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 2
        CONST 2                                                                                                                                                                        ; stack_depth = 3
        SHL                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $2                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $2                                                                                                                                                                   ; stack_depth = 2
        CONST 96                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $3                                                                                                                                                                   ; stack_depth = 2
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                       ; stack_depth = 2
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 3
        CONST 1                                                                                                                                                                        ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                       ; stack_depth = 3
        CONST 8                                                                                                                                                                        ; stack_depth = 4
        SHL                                                                                                                                                                            ; stack_depth = 3
        OR                                                                                                                                                                             ; stack_depth = 2
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 3
        CONST 2                                                                                                                                                                        ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                       ; stack_depth = 3
        CONST 16                                                                                                                                                                       ; stack_depth = 4
        SHL                                                                                                                                                                            ; stack_depth = 3
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 4
        CONST 3                                                                                                                                                                        ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                       ; stack_depth = 4
        CONST 24                                                                                                                                                                       ; stack_depth = 5
        SHL                                                                                                                                                                            ; stack_depth = 4
        OR                                                                                                                                                                             ; stack_depth = 3
        OR                                                                                                                                                                             ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JIF .loop_3_start ; relative depth = 0 entry depth = 0                                                                                                                         ; stack_depth = 0
    .loop_3_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 1
    LOCAL_SET $2                                                                                                                                                                       ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $3                                                                                                                                                                       ; stack_depth = 0
    .loop_4_start: ; label = @1                                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 12                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_TEE $1                                                                                                                                                                   ; stack_depth = 2
        CONST 8                                                                                                                                                                        ; stack_depth = 3
        SHR_U                                                                                                                                                                          ; stack_depth = 2
        CONST 255                                                                                                                                                                      ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        CONST 208                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                       ; stack_depth = 2
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 3
        CONST 2                                                                                                                                                                        ; stack_depth = 4
        SHL                                                                                                                                                                            ; stack_depth = 3
        CONST 160                                                                                                                                                                      ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 3
        LOCAL_GET $2                                                                                                                                                                   ; stack_depth = 4
        XOR                                                                                                                                                                            ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 3
        CONST 16                                                                                                                                                                       ; stack_depth = 4
        SHR_U                                                                                                                                                                          ; stack_depth = 3
        CONST 255                                                                                                                                                                      ; stack_depth = 4
        AND                                                                                                                                                                            ; stack_depth = 3
        CONST 208                                                                                                                                                                      ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                       ; stack_depth = 3
        CONST 8                                                                                                                                                                        ; stack_depth = 4
        SHL                                                                                                                                                                            ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 3
        CONST 24                                                                                                                                                                       ; stack_depth = 4
        SHR_U                                                                                                                                                                          ; stack_depth = 3
        CONST 208                                                                                                                                                                      ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                       ; stack_depth = 3
        CONST 16                                                                                                                                                                       ; stack_depth = 4
        SHL                                                                                                                                                                            ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 3
        CONST 255                                                                                                                                                                      ; stack_depth = 4
        AND                                                                                                                                                                            ; stack_depth = 3
        CONST 208                                                                                                                                                                      ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                       ; stack_depth = 3
        CONST 24                                                                                                                                                                       ; stack_depth = 4
        SHL                                                                                                                                                                            ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $2                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $20 ; Pop value into temp local                                                                                                                                      ; stack_depth = 1
        CONST 16 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $20 ; Restore Value                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $2                                                                                                                                                                   ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 4                                                                                                                                                                        ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                      ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $5                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $20 ; Pop value into temp local                                                                                                                                      ; stack_depth = 1
        CONST 20 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $20 ; Restore Value                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 8                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_GET $5                                                                                                                                                                   ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $5                                                                                                                                                                   ; stack_depth = 2
        LOCAL_SET $20 ; Pop value into temp local                                                                                                                                      ; stack_depth = 1
        CONST 24 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $20 ; Restore Value                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 2
        LOCAL_GET $5                                                                                                                                                                   ; stack_depth = 3
        XOR                                                                                                                                                                            ; stack_depth = 2
        LOCAL_SET $20 ; Pop value into temp local                                                                                                                                      ; stack_depth = 1
        CONST 28 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $20 ; Restore Value                                                                                                                                                  ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 16                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $0                                                                                                                                                                   ; stack_depth = 0
        LOCAL_GET $3                                                                                                                                                                   ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $3                                                                                                                                                                   ; stack_depth = 1
        CONST 10                                                                                                                                                                       ; stack_depth = 2
        NE                                                                                                                                                                             ; stack_depth = 1
        JIF .loop_4_start ; relative depth = 0 entry depth = 0                                                                                                                         ; stack_depth = 0
    .loop_4_end: ; label = @0 entry depth = 0                                                                                                                                          ; stack_depth = 0
    LOCAL_GET $4                                                                                                                                                                       ; stack_depth = 1
    CONST 2048                                                                                                                                                                         ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $20 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $20 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    GT_S                                                                                                                                                                               ; stack_depth = 1
    JZ .if_3_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        .loop_5_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $10                                                                                                                                                              ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 80                                                                                                                                                                   ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 81                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            CONST 82                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 83                                                                                                                                                                   ; stack_depth = 4
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 4
            CONST 24                                                                                                                                                                   ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 84                                                                                                                                                                   ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 85                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            CONST 86                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 87                                                                                                                                                                   ; stack_depth = 4
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 4
            CONST 24                                                                                                                                                                   ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $4                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $4                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 88                                                                                                                                                                   ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 89                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            CONST 90                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 91                                                                                                                                                                   ; stack_depth = 4
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 4
            CONST 24                                                                                                                                                                   ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 92                                                                                                                                                                   ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 2
            CONST 93                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            CONST 94                                                                                                                                                                   ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            CONST 95                                                                                                                                                                   ; stack_depth = 4
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 4
            CONST 24                                                                                                                                                                   ; stack_depth = 5
            SHL                                                                                                                                                                        ; stack_depth = 4
            OR                                                                                                                                                                         ; stack_depth = 3
            OR                                                                                                                                                                         ; stack_depth = 2
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 3
            CONST 12                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            GE_S                                                                                                                                                                       ; stack_depth = 1
            JZ .if_4_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $6                                                                                                                                                           ; stack_depth = 1
                CONST 1                                                                                                                                                                ; stack_depth = 2
                SHR_U                                                                                                                                                                  ; stack_depth = 1
                LOCAL_SET $9                                                                                                                                                           ; stack_depth = 0
                .loop_6_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $6                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 16 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 4                                                                                                                                                            ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                          ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $7                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 20 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 8                                                                                                                                                            ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                          ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $8                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 24 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 12                                                                                                                                                           ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                         ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $5                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 28 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 16                                                                                                                                                           ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                         ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 20                                                                                                                                                           ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                         ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $4                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 4 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 24                                                                                                                                                           ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                         ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 8 ; Push offset                                                                                                                                              ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                         ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $8                                                                                                                                                       ; stack_depth = 2
                    CONST 22                                                                                                                                                           ; stack_depth = 3
                    SHR_U                                                                                                                                                              ; stack_depth = 2
                    CONST 1020                                                                                                                                                         ; stack_depth = 3
                    AND                                                                                                                                                                ; stack_depth = 2
                    CONST 7632                                                                                                                                                         ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 2
                    LOCAL_GET $7                                                                                                                                                       ; stack_depth = 3
                    CONST 14                                                                                                                                                           ; stack_depth = 4
                    SHR_U                                                                                                                                                              ; stack_depth = 3
                    CONST 1020                                                                                                                                                         ; stack_depth = 4
                    AND                                                                                                                                                                ; stack_depth = 3
                    CONST 6608                                                                                                                                                         ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 3
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 4
                    CONST 6                                                                                                                                                            ; stack_depth = 5
                    SHR_U                                                                                                                                                              ; stack_depth = 4
                    CONST 1020                                                                                                                                                         ; stack_depth = 5
                    AND                                                                                                                                                                ; stack_depth = 4
                    CONST 5584                                                                                                                                                         ; stack_depth = 5
                    ADD                                                                                                                                                                ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 4
                    LOCAL_GET $5                                                                                                                                                       ; stack_depth = 5
                    CONST 255                                                                                                                                                          ; stack_depth = 6
                    AND                                                                                                                                                                ; stack_depth = 5
                    CONST 2                                                                                                                                                            ; stack_depth = 6
                    SHL                                                                                                                                                                ; stack_depth = 5
                    CONST 4560                                                                                                                                                         ; stack_depth = 6
                    ADD                                                                                                                                                                ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 5
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 6
                    CONST 28                                                                                                                                                           ; stack_depth = 7
                    ADD                                                                                                                                                                ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                         ; stack_depth = 6
                    XOR                                                                                                                                                                ; stack_depth = 5
                    XOR                                                                                                                                                                ; stack_depth = 4
                    XOR                                                                                                                                                                ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    LOCAL_TEE $5                                                                                                                                                       ; stack_depth = 2
                    LOCAL_SET $20 ; Pop value into temp local                                                                                                                          ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $20 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    CONST 32                                                                                                                                                           ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $9                                                                                                                                                       ; stack_depth = 1
                    CONST 2                                                                                                                                                            ; stack_depth = 2
                    GT_S                                                                                                                                                               ; stack_depth = 1
                    LOCAL_SET $6                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $9                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $9                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $6                                                                                                                                                       ; stack_depth = 1
                    JIF .loop_6_start ; relative depth = 0 entry depth = 0                                                                                                             ; stack_depth = 0
                .loop_6_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
            .if_4_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_4_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 2
            CONST 22                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 1020                                                                                                                                                                 ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 7632                                                                                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 3
            CONST 14                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 1020                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 6608                                                                                                                                                                 ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 4
            CONST 6                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            CONST 1020                                                                                                                                                                 ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            CONST 5584                                                                                                                                                                 ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 4
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 5
            CONST 255                                                                                                                                                                  ; stack_depth = 6
            AND                                                                                                                                                                        ; stack_depth = 5
            CONST 2                                                                                                                                                                    ; stack_depth = 6
            SHL                                                                                                                                                                        ; stack_depth = 5
            CONST 4560                                                                                                                                                                 ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 5
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 6
            XOR                                                                                                                                                                        ; stack_depth = 5
            XOR                                                                                                                                                                        ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 22                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 1020                                                                                                                                                                 ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 7632                                                                                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 3
            CONST 14                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 1020                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 6608                                                                                                                                                                 ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 4
            CONST 6                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            CONST 1020                                                                                                                                                                 ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            CONST 5584                                                                                                                                                                 ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 4
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 5
            CONST 255                                                                                                                                                                  ; stack_depth = 6
            AND                                                                                                                                                                        ; stack_depth = 5
            CONST 2                                                                                                                                                                    ; stack_depth = 6
            SHL                                                                                                                                                                        ; stack_depth = 5
            CONST 4560                                                                                                                                                                 ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 5
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 6
            CONST 4                                                                                                                                                                    ; stack_depth = 7
            ADD                                                                                                                                                                        ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                  ; stack_depth = 6
            XOR                                                                                                                                                                        ; stack_depth = 5
            XOR                                                                                                                                                                        ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $7                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            CONST 22                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 1020                                                                                                                                                                 ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 7632                                                                                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 14                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 1020                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 6608                                                                                                                                                                 ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 4
            CONST 6                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            CONST 1020                                                                                                                                                                 ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            CONST 5584                                                                                                                                                                 ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 4
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 5
            CONST 255                                                                                                                                                                  ; stack_depth = 6
            AND                                                                                                                                                                        ; stack_depth = 5
            CONST 2                                                                                                                                                                    ; stack_depth = 6
            SHL                                                                                                                                                                        ; stack_depth = 5
            CONST 4560                                                                                                                                                                 ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 5
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 6
            CONST 8                                                                                                                                                                    ; stack_depth = 7
            ADD                                                                                                                                                                        ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 6
            XOR                                                                                                                                                                        ; stack_depth = 5
            XOR                                                                                                                                                                        ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $8                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 22                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            CONST 1020                                                                                                                                                                 ; stack_depth = 3
            AND                                                                                                                                                                        ; stack_depth = 2
            CONST 7632                                                                                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 2
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 3
            CONST 14                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 1020                                                                                                                                                                 ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 6608                                                                                                                                                                 ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 3
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 4
            CONST 6                                                                                                                                                                    ; stack_depth = 5
            SHR_U                                                                                                                                                                      ; stack_depth = 4
            CONST 1020                                                                                                                                                                 ; stack_depth = 5
            AND                                                                                                                                                                        ; stack_depth = 4
            CONST 5584                                                                                                                                                                 ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 4
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 5
            CONST 255                                                                                                                                                                  ; stack_depth = 6
            AND                                                                                                                                                                        ; stack_depth = 5
            CONST 2                                                                                                                                                                    ; stack_depth = 6
            SHL                                                                                                                                                                        ; stack_depth = 5
            CONST 4560                                                                                                                                                                 ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 5
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 6
            CONST 12                                                                                                                                                                   ; stack_depth = 7
            ADD                                                                                                                                                                        ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 6
            XOR                                                                                                                                                                        ; stack_depth = 5
            XOR                                                                                                                                                                        ; stack_depth = 4
            XOR                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $4                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $7                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $3                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $5                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $9                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 20                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $7                                                                                                                                                               ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $11                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $12                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $13                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $14                                                                                                                                                              ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $15                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $16                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $17                                                                                                                                                              ; stack_depth = 2
            LOCAL_GET $7                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $18                                                                                                                                                              ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            CONST 28                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $1                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $2                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $7                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 255                                                                                                                                                                  ; stack_depth = 4
            AND                                                                                                                                                                        ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $6                                                                                                                                                               ; stack_depth = 2
            LOCAL_GET $8                                                                                                                                                               ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHR_U                                                                                                                                                                      ; stack_depth = 3
            CONST 208                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                   ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            SHL                                                                                                                                                                        ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_TEE $7                                                                                                                                                               ; stack_depth = 2
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            CONST 126                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $6                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 125                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 124                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 123                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $18                                                                                                                                                              ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 122                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $17                                                                                                                                                              ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 121                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $16                                                                                                                                                              ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 120                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $15                                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 119                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $14                                                                                                                                                              ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 118                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $13                                                                                                                                                              ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 117                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $12                                                                                                                                                              ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 116                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $11                                                                                                                                                              ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 115                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $9                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 114                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $5                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 113                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $3                                                                                                                                                               ; stack_depth = 2
            CONST 8                                                                                                                                                                    ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 112                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $4                                                                                                                                                               ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            CONST 127                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $7                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            SHR_U                                                                                                                                                                      ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            CONST 32                                                                                                                                                                   ; stack_depth = 3
            CONST 64                                                                                                                                                                   ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 4
            CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 1, table_index: 0 }                                                                                 ; stack_depth = 4
            SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 1)                                                                                                                    ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $20 ; Pop value into temp local                                                                                                                                  ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $20 ; Restore Value                                                                                                                                              ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $19                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $19                                                                                                                                                              ; stack_depth = 1
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 2
            NE                                                                                                                                                                         ; stack_depth = 1
            JIF .loop_5_start ; relative depth = 0 entry depth = 0                                                                                                                     ; stack_depth = 0
        .loop_5_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
    .if_3_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_3_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    LOCAL_GET $10                                                                                                                                                                      ; stack_depth = 1
    CONST 288                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $20 ; Pop value into temp local                                                                                                                                          ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $20 ; Restore Value                                                                                                                                                      ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    CONST 0                                                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@__errno_location:
    CONST 8912                                                                                                                                                                         ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_2:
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
        CALL @func_13                                                                                                                                                                  ; stack_depth = 4
        SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                                                        ; stack_depth = 1
        LOCAL_SET $2                                                                                                                                                                   ; stack_depth = 0
        CONST @global_7                                                                                                                                                                ; stack_depth = 1
        LOAD32 ; global.get 7                                                                                                                                                          ; stack_depth = 1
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
@func_3:
    CONST 0 ; 0/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/6 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/6 local                                                                                                                                                                ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        CONST 128                                                                                                                                                                      ; stack_depth = 1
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
            CONST 128                                                                                                                                                                  ; stack_depth = 1
            LOCAL_GET $2                                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 1
        .block_1_end: ; label = @1 entry depth = 0                                                                                                                                     ; stack_depth = 1
        CONST 8912                                                                                                                                                                     ; stack_depth = 2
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
                CONST 9952                                                                                                                                                             ; stack_depth = 2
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
                CONST 9952                                                                                                                                                             ; stack_depth = 2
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
        CONST 8928                                                                                                                                                                     ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOCAL_SET $5 ; Pop value into temp local                                                                                                                                       ; stack_depth = 3
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOCAL_GET $5 ; Restore Value                                                                                                                                                   ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 3
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 4
        CONST 8936                                                                                                                                                                     ; stack_depth = 5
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
        CONST 9960                                                                                                                                                                     ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 3
        LOCAL_SET $1                                                                                                                                                                   ; stack_depth = 2
        CONST 9964                                                                                                                                                                     ; stack_depth = 3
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
        CONST 9960                                                                                                                                                                     ; stack_depth = 3
        LOCAL_GET $1                                                                                                                                                                   ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        OR                                                                                                                                                                             ; stack_depth = 4
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 9964                                                                                                                                                                     ; stack_depth = 3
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
@func_4:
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
                CONST 8928                                                                                                                                                             ; stack_depth = 4
                ADD                                                                                                                                                                    ; stack_depth = 3
                LOCAL_SET $3 ; Pop value into temp local                                                                                                                               ; stack_depth = 2
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_GET $3 ; Restore Value                                                                                                                                           ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 1
                LOCAL_GET $2                                                                                                                                                           ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                CONST 8936                                                                                                                                                             ; stack_depth = 4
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
                CONST 9960                                                                                                                                                             ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                              ; stack_depth = 2
                LOCAL_SET $0                                                                                                                                                           ; stack_depth = 1
                CONST 9964                                                                                                                                                             ; stack_depth = 2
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
                CONST 9960                                                                                                                                                             ; stack_depth = 2
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 3
                LOCAL_GET $1                                                                                                                                                           ; stack_depth = 4
                OR                                                                                                                                                                     ; stack_depth = 3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 1
                CONST 9964                                                                                                                                                             ; stack_depth = 2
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
                    CONST 9964                                                                                                                                                         ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_TEE $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $5                                                                                                                                                       ; stack_depth = 0
                    CONST 9960                                                                                                                                                         ; stack_depth = 1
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
                                        CONST 8936                                                                                                                                     ; stack_depth = 3
                                        ADD                                                                                                                                            ; stack_depth = 2
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 2
                                        LOCAL_TEE $0                                                                                                                                   ; stack_depth = 2
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 3
                                        CONST 8928                                                                                                                                     ; stack_depth = 4
                                        ADD                                                                                                                                            ; stack_depth = 3
                                        LOCAL_TEE $3                                                                                                                                   ; stack_depth = 3
                                        NE                                                                                                                                             ; stack_depth = 2
                                        JZ .if_4_else ; label = @10                                                                                                                    ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $8                                                                                                                               ; stack_depth = 3
                                            LOCAL_GET $-1                                                                                                                              ; stack_depth = 4
                                            CALL @func_4                                                                                                                               ; stack_depth = 4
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
                                            CONST 8932                                                                                                                                 ; stack_depth = 4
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
                                        CONST 9960                                                                                                                                     ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 3
                                        LOCAL_SET $1                                                                                                                                   ; stack_depth = 2
                                        CONST 9964                                                                                                                                     ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                      ; stack_depth = 3
                                        LOCAL_SET $2                                                                                                                                   ; stack_depth = 2
                                        CONST -2                                                                                                                                       ; stack_depth = 3
                                        CONST -1                                                                                                                                       ; stack_depth = 4
                                        LOCAL_GET $7                                                                                                                                   ; stack_depth = 5
                                        CONST 0                                                                                                                                        ; stack_depth = 6
                                        CALL @func_15                                                                                                                                  ; stack_depth = 6
                                        SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                        ; stack_depth = 3
                                        LOCAL_SET $0                                                                                                                                   ; stack_depth = 2
                                        CONST @global_7                                                                                                                                ; stack_depth = 3
                                        LOAD32 ; global.get 7                                                                                                                          ; stack_depth = 3
                                        LOCAL_SET $3                                                                                                                                   ; stack_depth = 2
                                        CONST 9960                                                                                                                                     ; stack_depth = 3
                                        LOCAL_GET $1                                                                                                                                   ; stack_depth = 4
                                        LOCAL_GET $0                                                                                                                                   ; stack_depth = 5
                                        AND                                                                                                                                            ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                     ; stack_depth = 2
                                        CONST 9964                                                                                                                                     ; stack_depth = 3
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
                                CONST 9964                                                                                                                                             ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 3
                                LOCAL_SET $5                                                                                                                                           ; stack_depth = 2
                                CONST 9960                                                                                                                                             ; stack_depth = 3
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
                                CONST 8936                                                                                                                                             ; stack_depth = 3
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
                                    CONST 8928                                                                                                                                         ; stack_depth = 4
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
                                        CALL @func_4                                                                                                                                   ; stack_depth = 4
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
                                CALL @func_3                                                                                                                                           ; stack_depth = 2
                                JIF .block_4_end ; relative depth = 2 entry depth = 1                                                                                                  ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                CONST 0                                                                                                                                                ; stack_depth = 3
                                EQ                                                                                                                                                     ; stack_depth = 2
                                JIF .block_1_end ; relative depth = 5 entry depth = 0                                                                                                  ; stack_depth = 1
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 2
                                LOCAL_GET $3                                                                                                                                           ; stack_depth = 3
                                CONST 4                                                                                                                                                ; stack_depth = 4
                                SHL                                                                                                                                                    ; stack_depth = 3
                                CONST 8928                                                                                                                                             ; stack_depth = 4
                                ADD                                                                                                                                                    ; stack_depth = 3
                                LOCAL_TEE $1                                                                                                                                           ; stack_depth = 3
                                EQ                                                                                                                                                     ; stack_depth = 2
                                JIF .block_1_end ; relative depth = 5 entry depth = 0                                                                                                  ; stack_depth = 1
                                .loop_3_start: ; label = @8                                                                                                                            ; stack_depth = 1
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 2
                                    LOCAL_GET $8                                                                                                                                       ; stack_depth = 3
                                    LOCAL_GET $-1                                                                                                                                      ; stack_depth = 4
                                    CALL @func_4                                                                                                                                       ; stack_depth = 4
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
                        CALL @func_3                                                                                                                                                   ; stack_depth = 2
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
@func_11:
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
    CONST @global_7 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $6 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 7                                                                                                                                                             ; stack_depth = 0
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
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 3
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 4
    CALL @func_11                                                                                                                                                                      ; stack_depth = 4
    SEEK_SP -3 ; Adjust stack after call (args: 4, rets: 1)                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-4                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_14:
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
@func_15:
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
    u32[1]= 18160

@global_1:
    u32[1]= 96

@global_2:
    u32[1]= 80

@global_3:
    u32[1]= 112

@global_4:
    u32[1]= 18160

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
    u8[1]= 1

@dummy_1:
    u8[16]= 0

@data_1:
;pos=81
    u8[49]= 17 34 51 68 85 102 119 136 153 170 187 204 221 238 255 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 170 170 170 170 170 170 170 170 170 170 170 170 170 170 170 170 240 70

@dummy_2:
    u8[65406]= 0 ;130

;end of data pos=65536