!CODE:
@indirect_call_wrapper:                                                                                                                                                                ; stack_depth = 0
    .call_block_0_start:                                                                                                                                                               ; stack_depth = 0
        .call_block_1_start:                                                                                                                                                           ; stack_depth = 0
            .call_block_2_start:                                                                                                                                                       ; stack_depth = 0
                .call_block_3_start:                                                                                                                                                   ; stack_depth = 0
                    .call_block_4_start:                                                                                                                                               ; stack_depth = 0
                        LOCAL_GET -1                                                                                                                                                   ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .call_block_0_end                                                                                                                                          ; stack_depth = 0
                        LOCAL_GET -1                                                                                                                                                   ; stack_depth = 1
                        CONST 1                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .call_block_1_end                                                                                                                                          ; stack_depth = 0
                        LOCAL_GET -1                                                                                                                                                   ; stack_depth = 1
                        CONST 2                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .call_block_2_end                                                                                                                                          ; stack_depth = 0
                        LOCAL_GET -1                                                                                                                                                   ; stack_depth = 1
                        CONST 3                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .call_block_3_end                                                                                                                                          ; stack_depth = 0
                        LOCAL_GET -1                                                                                                                                                   ; stack_depth = 1
                        CONST 4                                                                                                                                                        ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JIF .call_block_4_end                                                                                                                                          ; stack_depth = 0
                        EXIT ; No Matching Call Index in Table                                                                                                                         ; stack_depth = 0
                    .call_block_4_end:                                                                                                                                                 ; stack_depth = 0
                    SEEK_SP -1                                                                                                                                                        ; stack_depth = -1
                    CALL @func_10                                                                                                                                                     ; stack_depth = -1
                    RET                                                                                                                                                               ; stack_depth = -1
                .call_block_3_end:                                                                                                                                                    ; stack_depth = -1
                SEEK_SP -1                                                                                                                                                            ; stack_depth = -2
                CALL @func_8                                                                                                                                                          ; stack_depth = -2
                RET                                                                                                                                                                   ; stack_depth = -2
            .call_block_2_end:                                                                                                                                                        ; stack_depth = -2
            SEEK_SP -1                                                                                                                                                                ; stack_depth = -3
            CALL @func_6                                                                                                                                                              ; stack_depth = -3
            RET                                                                                                                                                                       ; stack_depth = -3
        .call_block_1_end:                                                                                                                                                            ; stack_depth = -3
        SEEK_SP -1                                                                                                                                                                    ; stack_depth = -4
        CALL @func_2                                                                                                                                                                  ; stack_depth = -4
        RET                                                                                                                                                                           ; stack_depth = -4
    .call_block_0_end:                                                                                                                                                                ; stack_depth = -4
    SEEK_SP -1                                                                                                                                                                        ; stack_depth = -5
    EXIT ; No Matching Call Index in Table                                                                                                                                            ; stack_depth = -5
                                                                                                                                                                                      ; stack_depth = -5
                                                                                                                                                                                      ; stack_depth = -5
@func_0:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 64                                                                                                                                                                           ; stack_depth = 2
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
    CALL @func_15                                                                                                                                                                      ; stack_depth = 2
    SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_1:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 320                                                                                                                                                                          ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                          ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 12                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                     ; stack_depth = 1
        CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 4, table_index: 0 }                                                                                     ; stack_depth = 1
        SEEK_SP -1 ; Adjust stack after call (args: 0, rets: 0)                                                                                                                        ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    EXIT ; Unreachable                                                                                                                                                                 ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_2:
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
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 88 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 80 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 84 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 76 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 72 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                        ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 80                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 84                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 72                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_3                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 76                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 0                                                                                                                                                                        ; stack_depth = 3
        CALL @func_4                                                                                                                                                                   ; stack_depth = 3
        SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 88                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 84                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 2
        SEEK_SP -1 ; DROP                                                                                                                                                              ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_15                                                                                                                                                                  ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 88                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 88                                                                                                                                                                       ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 3
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 4
        CONST 80                                                                                                                                                                       ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        CONST 84                                                                                                                                                                       ; stack_depth = 6
        ADD                                                                                                                                                                            ; stack_depth = 5
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 5
        CALL @func_5                                                                                                                                                                   ; stack_depth = 5
        SEEK_SP -5 ; Adjust stack after call (args: 5, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        CALL @func_0                                                                                                                                                                   ; stack_depth = 1
        SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                        ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 92 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    LOCAL_SET $-5                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 96                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-5                                                                                                                                                                      ; stack_depth = 0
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
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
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
    CONST 1634760805                                                                                                                                                                   ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 857760878                                                                                                                                                                    ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 2036477234                                                                                                                                                                   ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CONST 1797285236                                                                                                                                                                   ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 20                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 24                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 28                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 32                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 20                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 36                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 24                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 40                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 28                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-2                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 44                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_4:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 4 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                          ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                      ; stack_depth = 1
        CALL @func_11                                                                                                                                                                  ; stack_depth = 1
        JMP .if_0_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_0_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 1
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 48                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                          ; stack_depth = 1
    JZ .if_1_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                      ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        CALL @func_11                                                                                                                                                                  ; stack_depth = 1
        JMP .if_1_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_1_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 1
    .if_1_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 52                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 56                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 60                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_5:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 240                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 236 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 232 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 228 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 216 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 220 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 84 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 216                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                                        ; stack_depth = 1
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 2
    CONST 220                                                                                                                                                                          ; stack_depth = 3
    ADD                                                                                                                                                                                ; stack_depth = 2
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                                        ; stack_depth = 2
    OR                                                                                                                                                                                 ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 148 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 148, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 144 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 144, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 8                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 140 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 140, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 12                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 136 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 136, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 16                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 132 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 132, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 20                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 128 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 128, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 24                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 124 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 124, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 28                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 120 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 120, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 32                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 116 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 116, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 36                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 112 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 112, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 40                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 108 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 44                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 104 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 48                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 100 ; Push offset                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                   ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 52                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 96 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 56                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 92 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 236                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                                    ; stack_depth = 2
        CONST 60                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 88 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                    ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 220                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 216                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                                ; stack_depth = 2
            CONST 64                                                                                                                                                                   ; stack_depth = 3
            LT_U                                                                                                                                                                       ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            JZ .if_1_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-5                                                                                                                                                          ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 56                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 48                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 40                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 32                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 24                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 1
                CONST 8                                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 4 ; Push offset                                                                                                                                                  ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 12 ; Push offset                                                                                                                                                 ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                            ; stack_depth = 0
                .loop_1_start: ; label = @4                                                                                                                                            ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 216                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                        ; stack_depth = 1
                    LOCAL_SET $-5                                                                                                                                                      ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 220                                                                                                                                                          ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                        ; stack_depth = 1
                    LOCAL_TEE $-4                                                                                                                                                      ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    EQ                                                                                                                                                                 ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                         ; stack_depth = 2
                    LOCAL_GET $-5                                                                                                                                                      ; stack_depth = 3
                    LT_U                                                                                                                                                               ; stack_depth = 2
                    AND                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $-4                                                                                                                                                      ; stack_depth = 2
                    OR                                                                                                                                                                 ; stack_depth = 1
                    JZ .if_2_else ; label = @5                                                                                                                                         ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 12                                                                                                                                                       ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 16                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 232                                                                                                                                                      ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                    ; stack_depth = 2
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 3
                        CONST 12                                                                                                                                                       ; stack_depth = 4
                        ADD                                                                                                                                                            ; stack_depth = 3
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                       ; stack_depth = 2
                        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                      ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 12                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 2
                        CONST 1                                                                                                                                                        ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOCAL_SET $1 ; Pop value into temp local                                                                                                                       ; stack_depth = 1
                        CONST 12 ; Push offset                                                                                                                                         ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $1 ; Restore Value                                                                                                                                   ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                    ; stack_depth = 0
                        JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                         ; stack_depth = 0
                    .if_2_else: ; label = @4 entry depth = 0                                                                                                                           ; stack_depth = 0
                    .if_2_end: ; label = @4 entry depth = 0                                                                                                                            ; stack_depth = 0
                .loop_1_end: ; label = @3 entry depth = 0                                                                                                                              ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 16                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_TEE $-5                                                                                                                                                          ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 232 ; Push offset                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                           ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 228                                                                                                                                                              ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                            ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 84 ; Push offset                                                                                                                                                 ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                            ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-5                                                                                                                                                          ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 228 ; Push offset                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                           ; stack_depth = 0
            .if_1_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_1_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 148                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 148, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 212 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 144                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 144, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 208 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 140                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 140, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 204 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 136                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 136, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 200 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 132                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 132, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 196 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 128                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 128, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 192 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 124                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 124, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 188 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 120                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 120, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 184 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 116                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 116, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 180 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 112                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 112, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 176 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 108                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 172 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 104                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 168 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 100                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 164 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 96                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 160 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 92                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 156 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 88                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 152 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 20                                                                                                                                                                   ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            .loop_2_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 12                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                             ; stack_depth = 1
                JZ .if_3_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 212                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 196                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 212 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 164                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 212                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 164 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 180                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 164                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 180 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 196                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 180                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 196 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 212                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 196                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 212 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 164                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 212                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 164 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 180                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 164                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 180 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 196                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 180                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 196 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 208                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 192                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 208 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 160                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 208                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 160 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 176                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 160                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 176 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 192                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 176                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 192 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 208                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 192                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 208 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 160                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 208                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 160 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 176                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 160                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 176 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 192                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 176                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 192 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 204                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 188                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 204 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 156                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 204                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 156 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 172                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 156                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 172 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 188                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 172                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 188 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 204                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 188                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 204 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 156                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 204                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 156 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 172                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 156                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 172 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 188                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 172                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 188 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 200                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 184                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 200 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 152                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 200                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 152 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 168                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 152                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 168 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 184                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 168                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 184 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 200                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 184                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 200 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 152                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 200                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 152 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 168                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 152                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 168 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 184                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 168                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 184 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 212                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 192                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 212 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 152                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 212                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 152 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 172                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 152                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 172 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 192                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 172                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 192 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 212                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 192                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 212 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 152                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 212                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 152 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 172                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 152                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 172 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 192                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 172                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 192 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 208                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 188                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 208 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 164                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 208                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 164 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 168                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 164                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 168 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 188                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 168                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 188 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 208                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 188                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 208 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 164                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 208                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 164 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 168                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 164                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 168 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 188                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 168                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 188 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 204                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 184                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 204 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 160                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 204                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 160 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 180                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 160                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 180 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 184                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 180                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 184 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 204                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 184                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 204 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 160                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 204                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 160 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 180                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 160                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 180 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 184                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 180                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 184 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 200                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 196                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 200 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 156                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 200                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 16                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 156 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 176                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 156                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 176 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 196                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 176                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 196 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 200                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 196                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 200 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 156                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 200                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 8                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 156 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 176                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 156                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                        ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 176 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 196                                                                                                                                                          ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                        ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    CONST 176                                                                                                                                                          ; stack_depth = 4
                    ADD                                                                                                                                                                ; stack_depth = 3
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                        ; stack_depth = 3
                    XOR                                                                                                                                                                ; stack_depth = 2
                    CONST 7                                                                                                                                                            ; stack_depth = 3
                    CALL @func_12                                                                                                                                                      ; stack_depth = 3
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1)                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 196 ; Push offset                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    CONST 12                                                                                                                                                           ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                         ; stack_depth = 2
                    CONST 2                                                                                                                                                            ; stack_depth = 3
                    SUB                                                                                                                                                                ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_3_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_3_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_2_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 212                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 148                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 148, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 212 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 208                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 144                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 144, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 208 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 204                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 140                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 140, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 204 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 200                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 136                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 136, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 200 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 196                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 132                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 132, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 196 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 192                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 128                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 128, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 192 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 188                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 124                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 124, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 188 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 184                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 120                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 120, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 184 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 180                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 116                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 116, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 180 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 176                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 112                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 112, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 176 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 172                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 108                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 172 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 168                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 104                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 168 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 164                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 100                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 164 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 160                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 96                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 160 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 156                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 92                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 156 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 152                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 88                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                 ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 152 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 212                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 212 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 208                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 4                                                                                                                                                                    ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 208 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 204                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 8                                                                                                                                                                    ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 204 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 200                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 12                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 200 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 196                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 196 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 192                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 192 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 188                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 24                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 188 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 184                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 28                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 184 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 180                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 32                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 180 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 176                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 36                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 176 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 172                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 40                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 172 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 168                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 44                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 168 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 164                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 48                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 164 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 160                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 52                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 160 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 156                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 56                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 156 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 152                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                                ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 232                                                                                                                                                                  ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                                ; stack_depth = 3
            CONST 60                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            CALL @func_11                                                                                                                                                              ; stack_depth = 3
            XOR                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 152 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 100                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                ; stack_depth = 2
            CONST 1                                                                                                                                                                    ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 100 ; Push offset                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 100                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JZ .if_4_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 96                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                             ; stack_depth = 2
                CONST 1                                                                                                                                                                ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 96 ; Push offset                                                                                                                                                 ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                            ; stack_depth = 0
            .if_4_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_4_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 212                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 212, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 4                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 208                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 208, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 8                                                                                                                                                                    ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 204                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 204, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 12                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 200                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 200, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 196                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 196, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 20                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 192                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 192, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 24                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 188                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 188, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 28                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 184                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 184, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 180                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 180, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 36                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 176                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 176, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 40                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 172                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 172, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 44                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 168                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 168, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 48                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 164                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 164, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 52                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 160                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 160, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 56                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 156                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 156, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 228                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 60                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 152                                                                                                                                                                  ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 152, memory: 0 }                                                                                                ; stack_depth = 2
            CALL @func_9                                                                                                                                                               ; stack_depth = 2
            SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 216                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                                ; stack_depth = 1
            LOCAL_SET $-5                                                                                                                                                              ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 220                                                                                                                                                                  ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                                ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            LOCAL_GET $-5                                                                                                                                                              ; stack_depth = 2
            CONST 64                                                                                                                                                                   ; stack_depth = 3
            LE_U                                                                                                                                                                       ; stack_depth = 2
            AND                                                                                                                                                                        ; stack_depth = 1
            JZ .if_5_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 220                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                            ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                EQ                                                                                                                                                                     ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 216                                                                                                                                                              ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                            ; stack_depth = 2
                CONST 64                                                                                                                                                               ; stack_depth = 3
                LT_U                                                                                                                                                                   ; stack_depth = 2
                AND                                                                                                                                                                    ; stack_depth = 1
                JZ .if_6_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 0                                                                                                                                                            ; stack_depth = 2
                    LOCAL_SET $1 ; Pop value into temp local                                                                                                                           ; stack_depth = 1
                    CONST 12 ; Push offset                                                                                                                                             ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_GET $1 ; Restore Value                                                                                                                                       ; stack_depth = 2
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                        ; stack_depth = 0
                    .loop_3_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 220                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                    ; stack_depth = 1
                        SEEK_SP -1 ; DROP                                                                                                                                              ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 216                                                                                                                                                      ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                    ; stack_depth = 1
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 2
                        CONST 12                                                                                                                                                       ; stack_depth = 3
                        ADD                                                                                                                                                            ; stack_depth = 2
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                     ; stack_depth = 2
                        GT_U                                                                                                                                                           ; stack_depth = 1
                        JZ .if_7_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 84                                                                                                                                                   ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                 ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 12                                                                                                                                                   ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 228                                                                                                                                                  ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                ; stack_depth = 2
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 3
                            CONST 12                                                                                                                                                   ; stack_depth = 4
                            ADD                                                                                                                                                        ; stack_depth = 3
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                   ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 2
                            CONST 12                                                                                                                                                   ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                 ; stack_depth = 2
                            CONST 1                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            LOCAL_SET $1 ; Pop value into temp local                                                                                                                   ; stack_depth = 1
                            CONST 12 ; Push offset                                                                                                                                     ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_GET $1 ; Restore Value                                                                                                                               ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                ; stack_depth = 0
                            JMP .loop_3_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_7_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        .if_7_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                    .loop_3_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                .if_6_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_6_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 236                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                            ; stack_depth = 1
                CONST 48                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 100                                                                                                                                                              ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                            ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 236                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 236, memory: 0 }                                                                                            ; stack_depth = 1
                CONST 52                                                                                                                                                               ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 96                                                                                                                                                               ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 96, memory: 0 }                                                                                             ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                             ; stack_depth = 0
                JMP .if_5_end ; Jumping over else                                                                                                                                      ; stack_depth = 0
            .if_5_else: ; label = @3 entry depth = 0                                                                                                                                   ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 220                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                            ; stack_depth = 1
                CONST 1                                                                                                                                                                ; stack_depth = 2
                SUB                                                                                                                                                                    ; stack_depth = 1
                LOCAL_SET $-5                                                                                                                                                          ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 216                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                            ; stack_depth = 1
                CONST -64                                                                                                                                                              ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $-4                                                                                                                                                          ; stack_depth = 1
                SEEK_SP -1 ; DROP                                                                                                                                                      ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 216 ; Push offset                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 216, memory: 0 }                                                                                           ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-4                                                                                                                                                          ; stack_depth = 2
                CONST -64                                                                                                                                                              ; stack_depth = 3
                LT_U                                                                                                                                                                   ; stack_depth = 2
                JZ .if_8_else ; label = @4                                                                                                                                             ; stack_depth = 1
                    LOCAL_GET $-5                                                                                                                                                      ; stack_depth = 2
                    CONST 1                                                                                                                                                            ; stack_depth = 3
                    ADD                                                                                                                                                                ; stack_depth = 2
                    JMP .if_8_end ; Jumping over else                                                                                                                                  ; stack_depth = 2
                .if_8_else: ; label = @4 entry depth = 1                                                                                                                               ; stack_depth = 2
                    LOCAL_GET $-5                                                                                                                                                      ; stack_depth = 2
                .if_8_end: ; label = @3 entry depth = 1                                                                                                                                ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 220 ; Push offset                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 220, memory: 0 }                                                                                           ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 228                                                                                                                                                              ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                            ; stack_depth = 2
                CONST -64                                                                                                                                                              ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 228 ; Push offset                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 228, memory: 0 }                                                                                           ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 2
                CONST 232                                                                                                                                                              ; stack_depth = 3
                ADD                                                                                                                                                                    ; stack_depth = 2
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                            ; stack_depth = 2
                CONST -64                                                                                                                                                              ; stack_depth = 3
                SUB                                                                                                                                                                    ; stack_depth = 2
                LOCAL_SET $1 ; Pop value into temp local                                                                                                                               ; stack_depth = 1
                CONST 232 ; Push offset                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_GET $1 ; Restore Value                                                                                                                                           ; stack_depth = 2
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 232, memory: 0 }                                                                                           ; stack_depth = 0
                JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                 ; stack_depth = 0
            .if_5_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
    .if_0_else: ; label = @0 entry depth = 0                                                                                                                                           ; stack_depth = 0
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 240                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_6:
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
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 88 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 80 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 84 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 76 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 72 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                        ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 80                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 84                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 72                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_3                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 76                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                     ; stack_depth = 2
        CONST 0                                                                                                                                                                        ; stack_depth = 3
        CALL @func_7                                                                                                                                                                   ; stack_depth = 3
        SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 88                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 84                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 2
        SEEK_SP -1 ; DROP                                                                                                                                                              ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_15                                                                                                                                                                  ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 88                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 88                                                                                                                                                                       ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 3
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 4
        CONST 80                                                                                                                                                                       ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        CONST 84                                                                                                                                                                       ; stack_depth = 6
        ADD                                                                                                                                                                            ; stack_depth = 5
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 5
        CALL @func_5                                                                                                                                                                   ; stack_depth = 5
        SEEK_SP -5 ; Adjust stack after call (args: 5, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        CALL @func_0                                                                                                                                                                   ; stack_depth = 1
        SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                        ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 92 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 92                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                         ; stack_depth = 1
    LOCAL_SET $-5                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 96                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-5                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_7:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 12 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 8 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 4 ; Push offset                                                                                                                                                              ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                          ; stack_depth = 1
    JZ .if_0_else ; label = @1                                                                                                                                                         ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                      ; stack_depth = 1
        CALL @func_11                                                                                                                                                                  ; stack_depth = 1
        JMP .if_0_end ; Jumping over else                                                                                                                                              ; stack_depth = 1
    .if_0_else: ; label = @1 entry depth = 0                                                                                                                                           ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 1
    .if_0_end: ; label = @0 entry depth = 0                                                                                                                                            ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 48                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 52                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 4                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 56                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                          ; stack_depth = 1
    CONST 8                                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    CALL @func_11                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-3                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 12                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                         ; stack_depth = 1
    CONST 60                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 16                                                                                                                                                                           ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
@func_8:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 128                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-8                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 120 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 120, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-7                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 116 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 116, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-6                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 104 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 108 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 100 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 88 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 92 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 84 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                        ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 104                                                                                                                                                                      ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                    ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 108                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                    ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 92                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_SET $-5                                                                                                                                                                  ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 88                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_SET $-7                                                                                                                                                                  ; stack_depth = 0
        CONST 0                                                                                                                                                                        ; stack_depth = 1
        LOCAL_SET $-8                                                                                                                                                                  ; stack_depth = 0
        LOCAL_GET $-5                                                                                                                                                                  ; stack_depth = 1
        LOCAL_SET $-7                                                                                                                                                                  ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-7                                                                                                                                                                  ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 92                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                     ; stack_depth = 2
        SEEK_SP -1 ; DROP                                                                                                                                                              ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 88                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-7                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 2
        CALL @func_9                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-7                                                                                                                                                                  ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                      ; stack_depth = 2
        CALL @func_9                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 16                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-8                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 84                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_3                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-8                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 100                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                    ; stack_depth = 2
        LOCAL_GET $-7                                                                                                                                                                  ; stack_depth = 3
        CALL @func_4                                                                                                                                                                   ; stack_depth = 3
        SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-8                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 116                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 116, memory: 0 }                                                                                                    ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 120                                                                                                                                                                      ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 120, memory: 0 }                                                                                                    ; stack_depth = 3
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 4
        CONST 104                                                                                                                                                                      ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                    ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        CONST 108                                                                                                                                                                      ; stack_depth = 6
        ADD                                                                                                                                                                            ; stack_depth = 5
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                    ; stack_depth = 5
        CALL @func_5                                                                                                                                                                   ; stack_depth = 5
        SEEK_SP -5 ; Adjust stack after call (args: 5, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-8                                                                                                                                                                  ; stack_depth = 1
        CALL @func_0                                                                                                                                                                   ; stack_depth = 1
        SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                        ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 124 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 124, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 124                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 124, memory: 0 }                                                                                                        ; stack_depth = 1
    LOCAL_SET $-8                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 128                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-8                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-8                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_9:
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
@func_10:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    CONST @global_0                                                                                                                                                                    ; stack_depth = 1
    LOAD32 ; global.get 0                                                                                                                                                              ; stack_depth = 1
    CONST 112                                                                                                                                                                          ; stack_depth = 2
    SUB                                                                                                                                                                                ; stack_depth = 1
    LOCAL_TEE $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-7                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 104 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-6                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 100 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-5                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 88 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-4                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 92 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-3                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 84 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-2                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 80 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                        ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    LOCAL_GET $-1                                                                                                                                                                      ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 76 ; Push offset                                                                                                                                                             ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                        ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 88                                                                                                                                                                       ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 92                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                     ; stack_depth = 2
        OR                                                                                                                                                                             ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JZ .if_0_else ; label = @2                                                                                                                                                     ; stack_depth = 0
            JMP .block_0_end ; relative depth = 1 entry depth = 0                                                                                                                      ; stack_depth = 0
        .if_0_else: ; label = @1 entry depth = 0                                                                                                                                       ; stack_depth = 0
        .if_0_end: ; label = @1 entry depth = 0                                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-6                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 80                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 80, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_9                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-7                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 76                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }                                                                                                     ; stack_depth = 2
        CALL @func_3                                                                                                                                                                   ; stack_depth = 2
        SEEK_SP -2 ; Adjust stack after call (args: 2, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-7                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 84                                                                                                                                                                       ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 84, memory: 0 }                                                                                                     ; stack_depth = 2
        LOCAL_GET $-6                                                                                                                                                                  ; stack_depth = 3
        CALL @func_7                                                                                                                                                                   ; stack_depth = 3
        SEEK_SP -3 ; Adjust stack after call (args: 3, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-7                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        CONST 100                                                                                                                                                                      ; stack_depth = 3
        ADD                                                                                                                                                                            ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 100, memory: 0 }                                                                                                    ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        CONST 104                                                                                                                                                                      ; stack_depth = 4
        ADD                                                                                                                                                                            ; stack_depth = 3
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 104, memory: 0 }                                                                                                    ; stack_depth = 3
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 4
        CONST 88                                                                                                                                                                       ; stack_depth = 5
        ADD                                                                                                                                                                            ; stack_depth = 4
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 88, memory: 0 }                                                                                                     ; stack_depth = 4
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 5
        CONST 92                                                                                                                                                                       ; stack_depth = 6
        ADD                                                                                                                                                                            ; stack_depth = 5
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 92, memory: 0 }                                                                                                     ; stack_depth = 5
        CALL @func_5                                                                                                                                                                   ; stack_depth = 5
        SEEK_SP -5 ; Adjust stack after call (args: 5, rets: 0)                                                                                                                        ; stack_depth = 0
        LOCAL_GET $-7                                                                                                                                                                  ; stack_depth = 1
        CALL @func_0                                                                                                                                                                   ; stack_depth = 1
        SEEK_SP -1 ; Adjust stack after call (args: 1, rets: 0)                                                                                                                        ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 0                                                                                                                                                                            ; stack_depth = 2
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 1
    CONST 108 ; Push offset                                                                                                                                                            ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                       ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 108                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 108, memory: 0 }                                                                                                        ; stack_depth = 1
    LOCAL_SET $-7                                                                                                                                                                      ; stack_depth = 0
    LOCAL_GET $0                                                                                                                                                                       ; stack_depth = 1
    CONST 112                                                                                                                                                                          ; stack_depth = 2
    ADD                                                                                                                                                                                ; stack_depth = 1
    LOCAL_SET $1 ; Pop value into temp local                                                                                                                                           ; stack_depth = 0
    CONST @global_0 ; Push global address                                                                                                                                              ; stack_depth = 1
    LOCAL_GET $1 ; Restore Value                                                                                                                                                       ; stack_depth = 2
    STORE32 ; global.set 0                                                                                                                                                             ; stack_depth = 0
    LOCAL_GET $-7                                                                                                                                                                      ; stack_depth = 1
    LOCAL_SET $-7                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_11:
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
@func_12:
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
@entry:
    CONST 0 ; 0/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/5 local                                                                                                                                                                ; stack_depth = 0
    CONST 1234567789                                                                                                                                                                   ; stack_depth = 1
    LOCAL_SET $2                                                                                                                                                                       ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LE_S                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 336                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 160                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 288                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 20                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 1
            JZ .if_0_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                CALL @func_1                                                                                                                                                           ; stack_depth = 0
                EXIT ; Unreachable                                                                                                                                                     ; stack_depth = 0
            .if_0_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_0_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 28                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 16                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 20                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 3
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 4
            CONST 12                                                                                                                                                                   ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 4
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 5
            CONST 8                                                                                                                                                                    ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 5
            CONST 312                                                                                                                                                                  ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 6
            CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 0, table_index: 0 }                                                                                 ; stack_depth = 6
            SEEK_SP -5 ; Adjust stack after call (args: 5, rets: 1)                                                                                                                    ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            JZ .if_1_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                CONST -1                                                                                                                                                               ; stack_depth = 1
                LOCAL_SET $-1                                                                                                                                                          ; stack_depth = 0
                RET                                                                                                                                                                    ; stack_depth = 0
            .if_1_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_1_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            CONST @global_0                                                                                                                                                            ; stack_depth = 1
            LOAD32 ; global.get 0                                                                                                                                                      ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_TEE $0                                                                                                                                                               ; stack_depth = 1
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 496                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 336                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 160                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 288                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 256                                                                                                                                                                  ; stack_depth = 2
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 16                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 1
            SEEK_SP -1 ; DROP                                                                                                                                                          ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 20                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 1
            JZ .if_2_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                CALL @func_1                                                                                                                                                           ; stack_depth = 0
                EXIT ; Unreachable                                                                                                                                                     ; stack_depth = 0
            .if_2_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_2_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 28                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                 ; stack_depth = 1
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 2
            CONST 24                                                                                                                                                                   ; stack_depth = 3
            ADD                                                                                                                                                                        ; stack_depth = 2
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                 ; stack_depth = 2
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 3
            CONST 16                                                                                                                                                                   ; stack_depth = 4
            ADD                                                                                                                                                                        ; stack_depth = 3
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                 ; stack_depth = 3
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 4
            CONST 20                                                                                                                                                                   ; stack_depth = 5
            ADD                                                                                                                                                                        ; stack_depth = 4
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                 ; stack_depth = 4
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 5
            CONST 12                                                                                                                                                                   ; stack_depth = 6
            ADD                                                                                                                                                                        ; stack_depth = 5
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                 ; stack_depth = 5
            CONST 0                                                                                                                                                                    ; stack_depth = 6
            CONST 0                                                                                                                                                                    ; stack_depth = 7
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 8
            CONST 8                                                                                                                                                                    ; stack_depth = 9
            ADD                                                                                                                                                                        ; stack_depth = 8
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 8
            CONST 312                                                                                                                                                                  ; stack_depth = 9
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 9
            CONST 8                                                                                                                                                                   ; stack_depth = 10
            ADD                                                                                                                                                                        ; stack_depth = 9
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                  ; stack_depth = 9
            CALL @indirect_call_wrapper ; CALL_INDIRECT CallIndirect { type_index: 6, table_index: 0 }                                                                                 ; stack_depth = 9
            SEEK_SP -8 ; Adjust stack after call (args: 8, rets: 1)                                                                                                                    ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            LOCAL_GET $0                                                                                                                                                               ; stack_depth = 1
            CONST 32                                                                                                                                                                   ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $4 ; Pop value into temp local                                                                                                                                   ; stack_depth = 0
            CONST @global_0 ; Push global address                                                                                                                                      ; stack_depth = 1
            LOCAL_GET $4 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; global.set 0                                                                                                                                                     ; stack_depth = 0
            LOCAL_GET $1                                                                                                                                                               ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            EQ                                                                                                                                                                         ; stack_depth = 1
            JZ .if_3_else ; label = @3                                                                                                                                                 ; stack_depth = 0
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 1
                CONST 1                                                                                                                                                                ; stack_depth = 2
                ADD                                                                                                                                                                    ; stack_depth = 1
                LOCAL_TEE $3                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $-1                                                                                                                                                          ; stack_depth = 2
                EQ                                                                                                                                                                     ; stack_depth = 1
                JIF .block_0_end ; relative depth = 2 entry depth = 0                                                                                                                  ; stack_depth = 0
                JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                 ; stack_depth = 0
            .if_3_else: ; label = @2 entry depth = 0                                                                                                                                   ; stack_depth = 0
            .if_3_end: ; label = @2 entry depth = 0                                                                                                                                    ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0                                                                                                                                      ; stack_depth = 0
        CONST -3                                                                                                                                                                       ; stack_depth = 1
        LOCAL_SET $2                                                                                                                                                                   ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0                                                                                                                                         ; stack_depth = 0
    LOCAL_GET $2                                                                                                                                                                       ; stack_depth = 1
    LOCAL_SET $-1                                                                                                                                                                      ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@__errno_location:
    CONST 656                                                                                                                                                                          ; stack_depth = 1
    LOCAL_SET $0                                                                                                                                                                       ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
     ; Should have returned                                                                                                                                                            ; stack_depth = 0
@func_15:
    CONST 0 ; 0/2 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/2 local                                                                                                                                                                ; stack_depth = 0
    .block_0_start: ; label = @1                                                                                                                                                       ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        EQ                                                                                                                                                                             ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 1
        CONST 1                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 3                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 2 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 1 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 3                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 2                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 7                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 3 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                                      ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 9                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        CONST 3                                                                                                                                                                        ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 2
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 3
        SUB                                                                                                                                                                            ; stack_depth = 2
        CONST -4                                                                                                                                                                       ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 4                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 9                                                                                                                                                                        ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 8 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 4 ; Push offset                                                                                                                                                          ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 8                                                                                                                                                                        ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 12                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        CONST 25                                                                                                                                                                       ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 24 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 20 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 16 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        LOCAL_SET $1 ; Pop value into temp local                                                                                                                                       ; stack_depth = 1
        CONST 12 ; Push offset                                                                                                                                                         ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_GET $1 ; Restore Value                                                                                                                                                   ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                    ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 16                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 20                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 24                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 28                                                                                                                                                                       ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        CONST 0                                                                                                                                                                        ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                     ; stack_depth = 0
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 1
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 2
        CONST 4                                                                                                                                                                        ; stack_depth = 3
        AND                                                                                                                                                                            ; stack_depth = 2
        CONST 24                                                                                                                                                                       ; stack_depth = 3
        OR                                                                                                                                                                             ; stack_depth = 2
        LOCAL_TEE $0                                                                                                                                                                   ; stack_depth = 2
        SUB                                                                                                                                                                            ; stack_depth = 1
        LOCAL_TEE $-1                                                                                                                                                                  ; stack_depth = 1
        CONST 32                                                                                                                                                                       ; stack_depth = 2
        LT_U                                                                                                                                                                           ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0                                                                                                                          ; stack_depth = 0
        LOCAL_GET $-2                                                                                                                                                                  ; stack_depth = 1
        LOCAL_GET $0                                                                                                                                                                   ; stack_depth = 2
        ADD                                                                                                                                                                            ; stack_depth = 1
        LOCAL_SET $-2                                                                                                                                                                  ; stack_depth = 0
        .loop_0_start: ; label = @2                                                                                                                                                    ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 24 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 28 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 16 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 20 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 8 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 12 ; Push offset                                                                                                                                                     ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }                                                                                                ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                 ; stack_depth = 0
            LOCAL_GET $-2                                                                                                                                                              ; stack_depth = 1
            CONST 0                                                                                                                                                                    ; stack_depth = 2
            LOCAL_SET $1 ; Pop value into temp local                                                                                                                                   ; stack_depth = 1
            CONST 4 ; Push offset                                                                                                                                                      ; stack_depth = 2
            ADD                                                                                                                                                                        ; stack_depth = 1
            LOCAL_GET $1 ; Restore Value                                                                                                                                               ; stack_depth = 2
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
     ; End with no matching block-> Inserting return                                                                                                                                   ; stack_depth = 0
    RET                                                                                                                                                                                ; stack_depth = 0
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


!DATA:
;; Globals pos=0 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@global_0:
    u32[1]= 4768

@global_1:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[288]= 0

@data_0:
;pos=296
    u8[18]= 1 0 0 0 2 0 0 0 3 0 0 0 4 0 0 0 40 1

@dummy_1:
    u8[65222]= 0 ;314

;end of data pos=65536
