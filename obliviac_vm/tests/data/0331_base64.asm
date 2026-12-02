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
    CALL @func_12 ; stack_depth = 0
     ; End with no matching block-> Inserting return ; stack_depth = 0
    RET ; stack_depth = 0
@func_1:
    SEEK_SP 2 ; local_count = 2 ; stack_depth = 0
    CONST @global_0 ; stack_depth = 1
    LOAD32 ; global.get 0 ; stack_depth = 1
    CONST 16 ; stack_depth = 2
    SUB ; stack_depth = 1
    LOCAL_TEE $0 ; stack_depth = 1
    CONST @global_0 ; stack_depth = 2
    STORE32 ; global.set 0 ; stack_depth = 0
    LOCAL_GET $0 ; stack_depth = 1
    CONST 8
    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
    CONST 0 ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 0
    LOCAL_GET $0 ; stack_depth = 1
    CONST 8
    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
    CONST 1040 ; stack_depth = 2
    CONST 32 ; stack_depth = 3
    LOCAL_GET $0 ; stack_depth = 4
    CONST 4 ; stack_depth = 5
    ADD ; stack_depth = 4
    CONST 1024 ; stack_depth = 5
    CONST 15 ; stack_depth = 6
    CALL @func_2 ; stack_depth = 6
    SEEK_SP -4 ; Adjust stack after call (args: 5, rets: 1) ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 0
    .block_0_start: ; label = @1 ; stack_depth = 0
        .block_1_start: ; label = @2 ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            CONST 8 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
            CONST 0 ; stack_depth = 2
            EQ ; stack_depth = 1
            JIF .block_1_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            CONST 12
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
            CONST 34952 ; stack_depth = 2
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 0
            JMP .block_0_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
        .block_1_end: ; label = @1 entry depth = 0 ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        CONST 12
        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
        CONST 1040 ; stack_depth = 2
        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    LOCAL_GET $0 ; stack_depth = 1
    CONST 12 ; stack_depth = 2
    ADD ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 1
    LOCAL_SET $1 ; stack_depth = 0
    LOCAL_GET $0 ; stack_depth = 1
    CONST 16 ; stack_depth = 2
    ADD ; stack_depth = 1
    CONST @global_0 ; stack_depth = 2
    STORE32 ; global.set 0 ; stack_depth = 0
    LOCAL_GET $1 ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_2:
    SEEK_SP 5 ; local_count = 5 ; stack_depth = 0
    .block_0_start: ; label = @1 ; stack_depth = 0
        LOCAL_GET $-1 ; stack_depth = 1
        JIF .block_0_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
        LOCAL_GET $-3 ; stack_depth = 1
        CONST 0 ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
        CONST 0 ; stack_depth = 1
        LOCAL_SET $-5 ; stack_depth = 0
        RET ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    .block_1_start: ; label = @1 ; stack_depth = 0
        LOCAL_GET $-1 ; stack_depth = 1
        CONST 3 ; stack_depth = 2
        DIV ; stack_depth = 1
        LOCAL_TEE $0 ; stack_depth = 1
        LOCAL_GET $-1 ; stack_depth = 2
        LOCAL_GET $0 ; stack_depth = 3
        CONST 3 ; stack_depth = 4
        MUL ; stack_depth = 3
        NE ; stack_depth = 2
        ADD ; stack_depth = 1
        LOCAL_TEE $1 ; stack_depth = 1
        CONST 1073741824 ; stack_depth = 2
        LT_U ; stack_depth = 1
        JIF .block_1_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
        LOCAL_GET $-3 ; stack_depth = 1
        CONST -1 ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
        CONST -42 ; stack_depth = 1
        LOCAL_SET $-5 ; stack_depth = 0
        RET ; stack_depth = 0
    .block_1_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    .block_2_start: ; label = @1 ; stack_depth = 0
        .block_3_start: ; label = @2 ; stack_depth = 0
            LOCAL_GET $1 ; stack_depth = 1
            CONST 2 ; stack_depth = 2
            SHL ; stack_depth = 1
            CONST 1 ; stack_depth = 2
            OR ; stack_depth = 1
            LOCAL_TEE $1 ; stack_depth = 1
            LOCAL_GET $-4 ; stack_depth = 2
            GT_U ; stack_depth = 1
            JIF .block_3_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
            LOCAL_GET $-5 ; stack_depth = 1
            JIF .block_2_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
        .block_3_end: ; label = @1 entry depth = 0 ; stack_depth = 0
        LOCAL_GET $-3 ; stack_depth = 1
        LOCAL_GET $1 ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
        CONST -42 ; stack_depth = 1
        LOCAL_SET $-5 ; stack_depth = 0
        RET ; stack_depth = 0
    .block_2_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    .block_4_start: ; label = @1 ; stack_depth = 0
        .block_5_start: ; label = @2 ; stack_depth = 0
            LOCAL_GET $-1 ; stack_depth = 1
            CONST 3 ; stack_depth = 2
            GE_U ; stack_depth = 1
            JIF .block_5_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
            LOCAL_GET $-5 ; stack_depth = 1
            LOCAL_SET $0 ; stack_depth = 0
            JMP .block_4_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
        .block_5_end: ; label = @1 entry depth = 0 ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        CONST 3 ; stack_depth = 2
        MUL ; stack_depth = 1
        LOCAL_SET $3 ; stack_depth = 0
        LOCAL_GET $-5 ; stack_depth = 1
        LOCAL_SET $0 ; stack_depth = 0
        .loop_0_start: ; label = @2 ; stack_depth = 0
            LOCAL_GET $-2 ; stack_depth = 1
            CONST 2 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 } ; stack_depth = 1
            LOCAL_SET $-4 ; stack_depth = 0
            LOCAL_GET $-2 ; stack_depth = 1
            CONST 1 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 } ; stack_depth = 1
            LOCAL_SET $1 ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            LOCAL_GET $-2 ; stack_depth = 2
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 } ; stack_depth = 2
            LOCAL_TEE $4 ; stack_depth = 2
            CONST 2 ; stack_depth = 3
            SHR_U ; stack_depth = 2
            CALL @func_3 ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 } ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            CONST 1
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
            LOCAL_GET $4 ; stack_depth = 2
            CONST 4 ; stack_depth = 3
            SHL ; stack_depth = 2
            CONST 48 ; stack_depth = 3
            AND ; stack_depth = 2
            LOCAL_GET $1 ; stack_depth = 3
            CONST 4 ; stack_depth = 4
            SHR_U ; stack_depth = 3
            OR ; stack_depth = 2
            CALL @func_3 ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 } ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            CONST 2
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
            LOCAL_GET $1 ; stack_depth = 2
            CONST 2 ; stack_depth = 3
            SHL ; stack_depth = 2
            CONST 60 ; stack_depth = 3
            AND ; stack_depth = 2
            LOCAL_GET $-4 ; stack_depth = 3
            CONST 6 ; stack_depth = 4
            SHR_U ; stack_depth = 3
            OR ; stack_depth = 2
            CALL @func_3 ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 } ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            CONST 3
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
            LOCAL_GET $-4 ; stack_depth = 2
            CONST 63 ; stack_depth = 3
            AND ; stack_depth = 2
            CALL @func_3 ; stack_depth = 2
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 } ; stack_depth = 0
            LOCAL_GET $0 ; stack_depth = 1
            CONST 4 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOCAL_SET $0 ; stack_depth = 0
            LOCAL_GET $-2 ; stack_depth = 1
            CONST 3 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOCAL_SET $-2 ; stack_depth = 0
            LOCAL_GET $2 ; stack_depth = 1
            CONST 3 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOCAL_TEE $2 ; stack_depth = 1
            LOCAL_GET $3 ; stack_depth = 2
            LT_U ; stack_depth = 1
            JIF .loop_0_start ; relative depth = 0 entry depth = 0 ; stack_depth = 0
        .loop_0_end: ; label = @1 entry depth = 0 ; stack_depth = 0
    .block_4_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    .block_6_start: ; label = @1 ; stack_depth = 0
        LOCAL_GET $-1 ; stack_depth = 1
        LOCAL_GET $2 ; stack_depth = 2
        LE_U ; stack_depth = 1
        JIF .block_6_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
        LOCAL_GET $-2 ; stack_depth = 1
        LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 } ; stack_depth = 1
        LOCAL_SET $-4 ; stack_depth = 0
        .block_7_start: ; label = @2 ; stack_depth = 0
            CONST 0 ; stack_depth = 1
            LOCAL_GET $2 ; stack_depth = 2
            CONST 1 ; stack_depth = 3
            ADD ; stack_depth = 2
            LOCAL_GET $-1 ; stack_depth = 3
            GE_U ; stack_depth = 2
            LOCAL_TEE $2 ; stack_depth = 2
            JIF .block_7_end ; relative depth = 0 entry depth = 0 ; stack_depth = 1
            SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 0
            LOCAL_GET $-2 ; stack_depth = 1
            CONST 1 ; stack_depth = 2
            ADD ; stack_depth = 1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 } ; stack_depth = 1
        .block_7_end: ; label = @1 entry depth = 0 ; stack_depth = 1
        LOCAL_SET $1 ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        LOCAL_GET $-4 ; stack_depth = 2
        CONST 252 ; stack_depth = 3
        AND ; stack_depth = 2
        CONST 2 ; stack_depth = 3
        SHR_U ; stack_depth = 2
        CALL @func_3 ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 } ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        CONST 1
        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
        LOCAL_GET $-4 ; stack_depth = 2
        CONST 4 ; stack_depth = 3
        SHL ; stack_depth = 2
        CONST 48 ; stack_depth = 3
        AND ; stack_depth = 2
        LOCAL_GET $1 ; stack_depth = 3
        CONST 4 ; stack_depth = 4
        SHR_U ; stack_depth = 3
        OR ; stack_depth = 2
        CALL @func_3 ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 } ; stack_depth = 0
        .block_8_start: ; label = @2 ; stack_depth = 0
            CONST 61 ; stack_depth = 1
            LOCAL_GET $2 ; stack_depth = 2
            JIF .block_8_end ; relative depth = 0 entry depth = 0 ; stack_depth = 1
            SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 0
            LOCAL_GET $1 ; stack_depth = 1
            CONST 2 ; stack_depth = 2
            SHL ; stack_depth = 1
            CONST 60 ; stack_depth = 2
            AND ; stack_depth = 1
            CALL @func_3 ; stack_depth = 1
        .block_8_end: ; label = @1 entry depth = 0 ; stack_depth = 1
        LOCAL_SET $-2 ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        CONST 3
        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
        CONST 61 ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 } ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        CONST 2
        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
        LOCAL_GET $-2 ; stack_depth = 2
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 } ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        CONST 4 ; stack_depth = 2
        ADD ; stack_depth = 1
        LOCAL_SET $0 ; stack_depth = 0
    .block_6_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    LOCAL_GET $-3 ; stack_depth = 1
    LOCAL_GET $0 ; stack_depth = 2
    LOCAL_GET $-5 ; stack_depth = 3
    SUB ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
    LOCAL_GET $0 ; stack_depth = 1
    CONST 0 ; stack_depth = 2
    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 } ; stack_depth = 0
    CONST 0 ; stack_depth = 1
    LOCAL_SET $-5 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_3:
    LOCAL_GET $-1 ; stack_depth = 1
    CONST 16321 ; stack_depth = 2
    ADD ; stack_depth = 1
    CONST 63 ; stack_depth = 2
    LOCAL_GET $-1 ; stack_depth = 3
    SUB ; stack_depth = 2
    OR ; stack_depth = 1
    CONST 8 ; stack_depth = 2
    SHR_U ; stack_depth = 1
    CONST -1 ; stack_depth = 2
    XOR ; stack_depth = 1
    CONST 47 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 16322 ; stack_depth = 3
    ADD ; stack_depth = 2
    CONST 62 ; stack_depth = 3
    LOCAL_GET $-1 ; stack_depth = 4
    SUB ; stack_depth = 3
    OR ; stack_depth = 2
    CONST 8 ; stack_depth = 3
    SHR_U ; stack_depth = 2
    CONST -1 ; stack_depth = 3
    XOR ; stack_depth = 2
    CONST 43 ; stack_depth = 3
    AND ; stack_depth = 2
    LOCAL_GET $-1 ; stack_depth = 3
    CONST 4 ; stack_depth = 4
    SUB ; stack_depth = 3
    LOCAL_GET $-1 ; stack_depth = 4
    CONST 65484 ; stack_depth = 5
    ADD ; stack_depth = 4
    CONST 61 ; stack_depth = 5
    LOCAL_GET $-1 ; stack_depth = 6
    SUB ; stack_depth = 5
    OR ; stack_depth = 4
    CONST 8 ; stack_depth = 5
    SHR_U ; stack_depth = 4
    CONST -1 ; stack_depth = 5
    XOR ; stack_depth = 4
    AND ; stack_depth = 3
    LOCAL_GET $-1 ; stack_depth = 4
    CONST 71 ; stack_depth = 5
    ADD ; stack_depth = 4
    LOCAL_GET $-1 ; stack_depth = 5
    CONST 65510 ; stack_depth = 6
    ADD ; stack_depth = 5
    CONST 51 ; stack_depth = 6
    LOCAL_GET $-1 ; stack_depth = 7
    SUB ; stack_depth = 6
    OR ; stack_depth = 5
    CONST 8 ; stack_depth = 6
    SHR_U ; stack_depth = 5
    CONST -1 ; stack_depth = 6
    XOR ; stack_depth = 5
    AND ; stack_depth = 4
    LOCAL_GET $-1 ; stack_depth = 5
    CONST 65 ; stack_depth = 6
    ADD ; stack_depth = 5
    CONST 25 ; stack_depth = 6
    LOCAL_GET $-1 ; stack_depth = 7
    SUB ; stack_depth = 6
    CONST 8 ; stack_depth = 7
    SHR_U ; stack_depth = 6
    CONST -1 ; stack_depth = 7
    XOR ; stack_depth = 6
    AND ; stack_depth = 5
    OR ; stack_depth = 4
    OR ; stack_depth = 3
    OR ; stack_depth = 2
    OR ; stack_depth = 1
    CONST 255 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_4:
    CONST 0 ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_5:
    CONST 1076 ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_6:
    SEEK_SP 1 ; local_count = 1 ; stack_depth = 0
    CONST 256 ; memory.size ; stack_depth = 1
    CONST 16 ; stack_depth = 2
    SHL ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_7:
    SEEK_SP 11 ; local_count = 11 ; stack_depth = 0
    CONST @global_0 ; stack_depth = 1
    LOAD32 ; global.get 0 ; stack_depth = 1
    CONST 16 ; stack_depth = 2
    SUB ; stack_depth = 1
    LOCAL_TEE $7 ; stack_depth = 1
    CONST @global_0 ; stack_depth = 2
    STORE32 ; global.set 0 ; stack_depth = 0
    .block_0_start: ; label = @1 ; stack_depth = 0
        .block_1_start: ; label = @2 ; stack_depth = 0
            .block_2_start: ; label = @3 ; stack_depth = 0
                .block_3_start: ; label = @4 ; stack_depth = 0
                    .block_4_start: ; label = @5 ; stack_depth = 0
                        .block_5_start: ; label = @6 ; stack_depth = 0
                            .block_6_start: ; label = @7 ; stack_depth = 0
                                .block_7_start: ; label = @8 ; stack_depth = 0
                                    .block_8_start: ; label = @9 ; stack_depth = 0
                                        .block_9_start: ; label = @10 ; stack_depth = 0
                                            .block_10_start: ; label = @11 ; stack_depth = 0
                                                .block_11_start: ; label = @12 ; stack_depth = 0
                                                    LOCAL_GET $-1 ; stack_depth = 1
                                                    CONST 244 ; stack_depth = 2
                                                    GT_U ; stack_depth = 1
                                                    JIF .block_11_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                    .block_12_start: ; label = @13 ; stack_depth = 0
                                                        CONST 1080 ; stack_depth = 1
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        LOCAL_TEE $4 ; stack_depth = 1
                                                        CONST 16 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        CONST 11 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        CONST -8 ; stack_depth = 4
                                                        AND ; stack_depth = 3
                                                        LOCAL_GET $-1 ; stack_depth = 4
                                                        CONST 11 ; stack_depth = 5
                                                        LT_U ; stack_depth = 4
                                                        CALL @select ; stack_depth = 4
                                                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                        LOCAL_TEE $6 ; stack_depth = 2
                                                        CONST 3 ; stack_depth = 3
                                                        SHR_U ; stack_depth = 2
                                                        LOCAL_TEE $2 ; stack_depth = 2
                                                        SHR_U ; stack_depth = 1
                                                        LOCAL_TEE $-1 ; stack_depth = 1
                                                        CONST 3 ; stack_depth = 2
                                                        AND ; stack_depth = 1
                                                        CONST 0 ; stack_depth = 2
                                                        EQ ; stack_depth = 1
                                                        JIF .block_12_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                        LOCAL_GET $-1 ; stack_depth = 1
                                                        CONST -1 ; stack_depth = 2
                                                        XOR ; stack_depth = 1
                                                        CONST 1 ; stack_depth = 2
                                                        AND ; stack_depth = 1
                                                        LOCAL_GET $2 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOCAL_TEE $1 ; stack_depth = 1
                                                        CONST 3 ; stack_depth = 2
                                                        SHL ; stack_depth = 1
                                                        LOCAL_TEE $0 ; stack_depth = 1
                                                        CONST 1128 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        LOCAL_TEE $2 ; stack_depth = 1
                                                        CONST 8 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOCAL_SET $-1 ; stack_depth = 0
                                                        .block_13_start: ; label = @14 ; stack_depth = 0
                                                            .block_14_start: ; label = @15 ; stack_depth = 0
                                                                LOCAL_GET $2 ; stack_depth = 1
                                                                CONST 8 ; stack_depth = 2
                                                                ADD ; stack_depth = 1
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
                                                                LOCAL_TEE $6 ; stack_depth = 1
                                                                LOCAL_GET $0 ; stack_depth = 2
                                                                CONST 1120 ; stack_depth = 3
                                                                ADD ; stack_depth = 2
                                                                LOCAL_TEE $0 ; stack_depth = 2
                                                                NE ; stack_depth = 1
                                                                JIF .block_14_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                                CONST 1080 ; stack_depth = 1
                                                                CONST -2 ; stack_depth = 2
                                                                LOCAL_GET $1 ; stack_depth = 3
                                                                CALL @func_22 ; stack_depth = 3
                                                                SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1) ; stack_depth = 2
                                                                LOCAL_GET $4 ; stack_depth = 3
                                                                AND ; stack_depth = 2
                                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
                                                                JMP .block_13_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
                                                            .block_14_end: ; label = @14 entry depth = 0 ; stack_depth = 0
                                                            LOCAL_GET $6 ; stack_depth = 1
                                                            CONST 12
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                            LOCAL_GET $0 ; stack_depth = 2
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 0
                                                            LOCAL_GET $0 ; stack_depth = 1
                                                            CONST 8
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                            LOCAL_GET $6 ; stack_depth = 2
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 0
                                                        .block_13_end: ; label = @13 entry depth = 0 ; stack_depth = 0
                                                        LOCAL_GET $2 ; stack_depth = 1
                                                        CONST 4
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                        LOCAL_GET $1 ; stack_depth = 2
                                                        CONST 3 ; stack_depth = 3
                                                        SHL ; stack_depth = 2
                                                        LOCAL_TEE $1 ; stack_depth = 2
                                                        CONST 3 ; stack_depth = 3
                                                        OR ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 0
                                                        LOCAL_GET $1 ; stack_depth = 1
                                                        LOCAL_GET $2 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        CONST 4 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOCAL_TEE $2 ; stack_depth = 1
                                                        LOCAL_GET $2 ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        CONST 1 ; stack_depth = 3
                                                        OR ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
                                                        JMP .block_0_end ; relative depth = 12 entry depth = 0 ; stack_depth = 0
                                                    .block_12_end: ; label = @12 entry depth = 0 ; stack_depth = 0
                                                    LOCAL_GET $6 ; stack_depth = 1
                                                    CONST 1088 ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $8 ; stack_depth = 2
                                                    LE_U ; stack_depth = 1
                                                    JIF .block_10_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
                                                    .block_15_start: ; label = @13 ; stack_depth = 0
                                                        LOCAL_GET $-1 ; stack_depth = 1
                                                        CONST 0 ; stack_depth = 2
                                                        EQ ; stack_depth = 1
                                                        JIF .block_15_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                        .block_16_start: ; label = @14 ; stack_depth = 0
                                                            .block_17_start: ; label = @15 ; stack_depth = 0
                                                                LOCAL_GET $-1 ; stack_depth = 1
                                                                LOCAL_GET $2 ; stack_depth = 2
                                                                SHL ; stack_depth = 1
                                                                CONST 2 ; stack_depth = 2
                                                                LOCAL_GET $2 ; stack_depth = 3
                                                                SHL ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                CONST 0 ; stack_depth = 3
                                                                LOCAL_GET $-1 ; stack_depth = 4
                                                                SUB ; stack_depth = 3
                                                                OR ; stack_depth = 2
                                                                AND ; stack_depth = 1
                                                                LOCAL_TEE $-1 ; stack_depth = 1
                                                                CONST 0 ; stack_depth = 2
                                                                LOCAL_GET $-1 ; stack_depth = 3
                                                                SUB ; stack_depth = 2
                                                                AND ; stack_depth = 1
                                                                CONST 1 ; stack_depth = 2
                                                                SUB ; stack_depth = 1
                                                                LOCAL_TEE $-1 ; stack_depth = 1
                                                                LOCAL_GET $-1 ; stack_depth = 2
                                                                CONST 12 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                CONST 16 ; stack_depth = 3
                                                                AND ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                SHR_U ; stack_depth = 1
                                                                LOCAL_TEE $2 ; stack_depth = 1
                                                                CONST 5 ; stack_depth = 2
                                                                SHR_U ; stack_depth = 1
                                                                CONST 8 ; stack_depth = 2
                                                                AND ; stack_depth = 1
                                                                LOCAL_TEE $1 ; stack_depth = 1
                                                                LOCAL_GET $-1 ; stack_depth = 2
                                                                OR ; stack_depth = 1
                                                                LOCAL_GET $2 ; stack_depth = 2
                                                                LOCAL_GET $1 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                CONST 2 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                CONST 4 ; stack_depth = 3
                                                                AND ; stack_depth = 2
                                                                LOCAL_TEE $2 ; stack_depth = 2
                                                                OR ; stack_depth = 1
                                                                LOCAL_GET $-1 ; stack_depth = 2
                                                                LOCAL_GET $2 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                CONST 1 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                CONST 2 ; stack_depth = 3
                                                                AND ; stack_depth = 2
                                                                LOCAL_TEE $2 ; stack_depth = 2
                                                                OR ; stack_depth = 1
                                                                LOCAL_GET $-1 ; stack_depth = 2
                                                                LOCAL_GET $2 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                CONST 1 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                CONST 1 ; stack_depth = 3
                                                                AND ; stack_depth = 2
                                                                LOCAL_TEE $2 ; stack_depth = 2
                                                                OR ; stack_depth = 1
                                                                LOCAL_GET $-1 ; stack_depth = 2
                                                                LOCAL_GET $2 ; stack_depth = 3
                                                                SHR_U ; stack_depth = 2
                                                                ADD ; stack_depth = 1
                                                                LOCAL_TEE $1 ; stack_depth = 1
                                                                CONST 3 ; stack_depth = 2
                                                                SHL ; stack_depth = 1
                                                                LOCAL_TEE $0 ; stack_depth = 1
                                                                CONST 1128 ; stack_depth = 2
                                                                ADD ; stack_depth = 1
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                                LOCAL_TEE $2 ; stack_depth = 1
                                                                CONST 8 ; stack_depth = 2
                                                                ADD ; stack_depth = 1
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
                                                                LOCAL_TEE $-1 ; stack_depth = 1
                                                                LOCAL_GET $0 ; stack_depth = 2
                                                                CONST 1120 ; stack_depth = 3
                                                                ADD ; stack_depth = 2
                                                                LOCAL_TEE $0 ; stack_depth = 2
                                                                NE ; stack_depth = 1
                                                                JIF .block_17_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                                CONST 1080 ; stack_depth = 1
                                                                CONST -2 ; stack_depth = 2
                                                                LOCAL_GET $1 ; stack_depth = 3
                                                                CALL @func_22 ; stack_depth = 3
                                                                SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1) ; stack_depth = 2
                                                                LOCAL_GET $4 ; stack_depth = 3
                                                                AND ; stack_depth = 2
                                                                LOCAL_TEE $4 ; stack_depth = 2
                                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
                                                                JMP .block_16_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
                                                            .block_17_end: ; label = @14 entry depth = 0 ; stack_depth = 0
                                                            LOCAL_GET $-1 ; stack_depth = 1
                                                            CONST 12
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                            LOCAL_GET $0 ; stack_depth = 2
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 0
                                                            LOCAL_GET $0 ; stack_depth = 1
                                                            CONST 8
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 0
                                                        .block_16_end: ; label = @13 entry depth = 0 ; stack_depth = 0
                                                        LOCAL_GET $2 ; stack_depth = 1
                                                        CONST 8 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOCAL_SET $-1 ; stack_depth = 0
                                                        LOCAL_GET $2 ; stack_depth = 1
                                                        CONST 4
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                        LOCAL_GET $6 ; stack_depth = 2
                                                        CONST 3 ; stack_depth = 3
                                                        OR ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 0
                                                        LOCAL_GET $2 ; stack_depth = 1
                                                        LOCAL_GET $6 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOCAL_TEE $0 ; stack_depth = 1
                                                        CONST 4
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 2
                                                        LOCAL_GET $1 ; stack_depth = 2
                                                        CONST 3 ; stack_depth = 3
                                                        SHL ; stack_depth = 2
                                                        LOCAL_TEE $3 ; stack_depth = 2
                                                        LOCAL_GET $6 ; stack_depth = 3
                                                        SUB ; stack_depth = 2
                                                        LOCAL_TEE $1 ; stack_depth = 2
                                                        CONST 1 ; stack_depth = 3
                                                        OR ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 0
                                                        LOCAL_GET $2 ; stack_depth = 1
                                                        LOCAL_GET $3 ; stack_depth = 2
                                                        ADD ; stack_depth = 1
                                                        LOCAL_GET $1 ; stack_depth = 2
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
                                                        .block_18_start: ; label = @14 ; stack_depth = 0
                                                            LOCAL_GET $8 ; stack_depth = 1
                                                            CONST 0 ; stack_depth = 2
                                                            EQ ; stack_depth = 1
                                                            JIF .block_18_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                            LOCAL_GET $8 ; stack_depth = 1
                                                            CONST 3 ; stack_depth = 2
                                                            SHR_U ; stack_depth = 1
                                                            LOCAL_TEE $3 ; stack_depth = 1
                                                            CONST 3 ; stack_depth = 2
                                                            SHL ; stack_depth = 1
                                                            CONST 1120 ; stack_depth = 2
                                                            ADD ; stack_depth = 1
                                                            LOCAL_SET $6 ; stack_depth = 0
                                                            CONST 1100 ; stack_depth = 1
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                            LOCAL_SET $2 ; stack_depth = 0
                                                            .block_19_start: ; label = @15 ; stack_depth = 0
                                                                .block_20_start: ; label = @16 ; stack_depth = 0
                                                                    LOCAL_GET $4 ; stack_depth = 1
                                                                    CONST 1 ; stack_depth = 2
                                                                    LOCAL_GET $3 ; stack_depth = 3
                                                                    SHL ; stack_depth = 2
                                                                    LOCAL_TEE $3 ; stack_depth = 2
                                                                    AND ; stack_depth = 1
                                                                    JIF .block_20_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
                                                                    CONST 1080 ; stack_depth = 1
                                                                    LOCAL_GET $3 ; stack_depth = 2
                                                                    LOCAL_GET $4 ; stack_depth = 3
                                                                    OR ; stack_depth = 2
                                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
                                                                    LOCAL_GET $6 ; stack_depth = 1
                                                                    JMP .block_19_end ; relative depth = 1 entry depth = 0 ; stack_depth = 1
                                                                .block_20_end: ; label = @15 entry depth = 0 ; stack_depth = 1
                                                                LOCAL_GET $6 ; stack_depth = 2
                                                                CONST 8 ; stack_depth = 3
                                                                ADD ; stack_depth = 2
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 2
                                                            .block_19_end: ; label = @14 entry depth = 0 ; stack_depth = 2
                                                            LOCAL_SET $3 ; stack_depth = 1
                                                            LOCAL_GET $6 ; stack_depth = 2
                                                            CONST 8
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                            LOCAL_GET $2 ; stack_depth = 3
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
                                                            LOCAL_GET $3 ; stack_depth = 2
                                                            CONST 12
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                            LOCAL_GET $2 ; stack_depth = 3
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 1
                                                            LOCAL_GET $2 ; stack_depth = 2
                                                            CONST 12
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                            LOCAL_GET $6 ; stack_depth = 3
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 1
                                                            LOCAL_GET $2 ; stack_depth = 2
                                                            CONST 8
                                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                            LOCAL_GET $3 ; stack_depth = 3
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
                                                        .block_18_end: ; label = @13 entry depth = 0 ; stack_depth = 1
                                                        CONST 1100 ; stack_depth = 2
                                                        LOCAL_GET $0 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        CONST 1088 ; stack_depth = 2
                                                        LOCAL_GET $1 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        JMP .block_0_end ; relative depth = 12 entry depth = 0 ; stack_depth = 1
                                                    .block_15_end: ; label = @12 entry depth = 0 ; stack_depth = 1
                                                    CONST 1084 ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $9 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    EQ ; stack_depth = 2
                                                    JIF .block_10_end ; relative depth = 1 entry depth = 0 ; stack_depth = 1
                                                    LOCAL_GET $9 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    LOCAL_GET $9 ; stack_depth = 4
                                                    SUB ; stack_depth = 3
                                                    AND ; stack_depth = 2
                                                    CONST 1 ; stack_depth = 3
                                                    SUB ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 12 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 16 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    SHR_U ; stack_depth = 2
                                                    LOCAL_TEE $2 ; stack_depth = 2
                                                    CONST 5 ; stack_depth = 3
                                                    SHR_U ; stack_depth = 2
                                                    CONST 8 ; stack_depth = 3
                                                    AND ; stack_depth = 2
                                                    LOCAL_TEE $1 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    OR ; stack_depth = 2
                                                    LOCAL_GET $2 ; stack_depth = 3
                                                    LOCAL_GET $1 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    CONST 2 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 4 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    OR ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    CONST 1 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 2 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    OR ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    CONST 1 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 1 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    OR ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    CONST 2 ; stack_depth = 3
                                                    SHL ; stack_depth = 2
                                                    CONST 1384 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $0 ; stack_depth = 2
                                                    CONST 4 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                                    CONST -8 ; stack_depth = 3
                                                    AND ; stack_depth = 2
                                                    LOCAL_GET $6 ; stack_depth = 3
                                                    SUB ; stack_depth = 2
                                                    LOCAL_SET $2 ; stack_depth = 1
                                                    LOCAL_GET $0 ; stack_depth = 2
                                                    LOCAL_SET $1 ; stack_depth = 1
                                                    .block_21_start: ; label = @13 ; stack_depth = 1
                                                        .loop_0_start: ; label = @14 ; stack_depth = 1
                                                            .block_22_start: ; label = @15 ; stack_depth = 1
                                                                LOCAL_GET $1 ; stack_depth = 2
                                                                CONST 16 ; stack_depth = 3
                                                                ADD ; stack_depth = 2
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                JIF .block_22_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                                LOCAL_GET $1 ; stack_depth = 2
                                                                CONST 20 ; stack_depth = 3
                                                                ADD ; stack_depth = 2
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                                CONST 0 ; stack_depth = 3
                                                                EQ ; stack_depth = 2
                                                                JIF .block_21_end ; relative depth = 2 entry depth = 1 ; stack_depth = 1
                                                            .block_22_end: ; label = @14 entry depth = 1 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            CONST 4 ; stack_depth = 3
                                                            ADD ; stack_depth = 2
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                                            CONST -8 ; stack_depth = 3
                                                            AND ; stack_depth = 2
                                                            LOCAL_GET $6 ; stack_depth = 3
                                                            SUB ; stack_depth = 2
                                                            LOCAL_TEE $1 ; stack_depth = 2
                                                            LOCAL_GET $2 ; stack_depth = 3
                                                            LOCAL_GET $1 ; stack_depth = 4
                                                            LOCAL_GET $2 ; stack_depth = 5
                                                            LT_U ; stack_depth = 4
                                                            LOCAL_TEE $1 ; stack_depth = 4
                                                            CALL @select ; stack_depth = 4
                                                            SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                            LOCAL_SET $2 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            LOCAL_GET $0 ; stack_depth = 3
                                                            LOCAL_GET $1 ; stack_depth = 4
                                                            CALL @select ; stack_depth = 4
                                                            SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                            LOCAL_SET $0 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            LOCAL_SET $1 ; stack_depth = 1
                                                            JMP .loop_0_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                        .loop_0_end: ; label = @13 entry depth = 1 ; stack_depth = 1
                                                        EXIT ; Unreachable ; stack_depth = 1
                                                    .block_21_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                    LOCAL_GET $0 ; stack_depth = 2
                                                    CONST 24 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 2
                                                    LOCAL_SET $10 ; stack_depth = 1
                                                    .block_23_start: ; label = @13 ; stack_depth = 1
                                                        LOCAL_GET $0 ; stack_depth = 2
                                                        CONST 12 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 2
                                                        LOCAL_TEE $3 ; stack_depth = 2
                                                        LOCAL_GET $0 ; stack_depth = 3
                                                        EQ ; stack_depth = 2
                                                        JIF .block_23_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                        LOCAL_GET $0 ; stack_depth = 2
                                                        CONST 8 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 2
                                                        LOCAL_TEE $-1 ; stack_depth = 2
                                                        SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 1
                                                        CONST 1096 ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        CONST 12
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 1
                                                        LOCAL_GET $3 ; stack_depth = 2
                                                        CONST 8
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
                                                        JMP .block_1_end ; relative depth = 11 entry depth = 0 ; stack_depth = 1
                                                    .block_23_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                    .block_24_start: ; label = @13 ; stack_depth = 1
                                                        LOCAL_GET $0 ; stack_depth = 2
                                                        CONST 20 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOCAL_TEE $1 ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        LOCAL_TEE $-1 ; stack_depth = 2
                                                        JIF .block_24_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                        LOCAL_GET $0 ; stack_depth = 2
                                                        CONST 16 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                        LOCAL_TEE $-1 ; stack_depth = 2
                                                        CONST 0 ; stack_depth = 3
                                                        EQ ; stack_depth = 2
                                                        JIF .block_9_end ; relative depth = 3 entry depth = 0 ; stack_depth = 1
                                                        LOCAL_GET $0 ; stack_depth = 2
                                                        CONST 16 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOCAL_SET $1 ; stack_depth = 1
                                                    .block_24_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                    .loop_1_start: ; label = @13 ; stack_depth = 1
                                                        LOCAL_GET $1 ; stack_depth = 2
                                                        LOCAL_SET $5 ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        LOCAL_TEE $3 ; stack_depth = 2
                                                        CONST 20 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOCAL_TEE $1 ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        LOCAL_TEE $-1 ; stack_depth = 2
                                                        JIF .loop_1_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                        LOCAL_GET $3 ; stack_depth = 2
                                                        CONST 16 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOCAL_SET $1 ; stack_depth = 1
                                                        LOCAL_GET $3 ; stack_depth = 2
                                                        CONST 16 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                        LOCAL_TEE $-1 ; stack_depth = 2
                                                        JIF .loop_1_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                    .loop_1_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                    LOCAL_GET $5 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                    JMP .block_1_end ; relative depth = 10 entry depth = 0 ; stack_depth = 1
                                                .block_11_end: ; label = @11 entry depth = 0 ; stack_depth = 1
                                                CONST -1 ; stack_depth = 2
                                                LOCAL_SET $6 ; stack_depth = 1
                                                LOCAL_GET $-1 ; stack_depth = 2
                                                CONST -65 ; stack_depth = 3
                                                GT_U ; stack_depth = 2
                                                JIF .block_10_end ; relative depth = 0 entry depth = 0 ; stack_depth = 1
                                                LOCAL_GET $-1 ; stack_depth = 2
                                                CONST 11 ; stack_depth = 3
                                                ADD ; stack_depth = 2
                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                CONST -8 ; stack_depth = 3
                                                AND ; stack_depth = 2
                                                LOCAL_SET $6 ; stack_depth = 1
                                                CONST 1084 ; stack_depth = 2
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                LOCAL_TEE $8 ; stack_depth = 2
                                                CONST 0 ; stack_depth = 3
                                                EQ ; stack_depth = 2
                                                JIF .block_10_end ; relative depth = 0 entry depth = 0 ; stack_depth = 1
                                                .block_25_start: ; label = @12 ; stack_depth = 1
                                                    CONST 0 ; stack_depth = 2
                                                    LOCAL_GET $6 ; stack_depth = 3
                                                    CONST 256 ; stack_depth = 4
                                                    LT_U ; stack_depth = 3
                                                    JIF .block_25_end ; relative depth = 0 entry depth = 1 ; stack_depth = 2
                                                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 1
                                                    CONST 31 ; stack_depth = 2
                                                    LOCAL_GET $6 ; stack_depth = 3
                                                    CONST 16777215 ; stack_depth = 4
                                                    GT_U ; stack_depth = 3
                                                    JIF .block_25_end ; relative depth = 0 entry depth = 1 ; stack_depth = 2
                                                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 1
                                                    LOCAL_GET $-1 ; stack_depth = 2
                                                    CONST 8 ; stack_depth = 3
                                                    SHR_U ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 1048320 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    CONST 16 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 8 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    SHL ; stack_depth = 2
                                                    LOCAL_TEE $2 ; stack_depth = 2
                                                    LOCAL_GET $2 ; stack_depth = 3
                                                    CONST 520192 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    CONST 16 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 4 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    SHL ; stack_depth = 2
                                                    LOCAL_TEE $1 ; stack_depth = 2
                                                    LOCAL_GET $1 ; stack_depth = 3
                                                    CONST 245760 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    CONST 16 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 2 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $1 ; stack_depth = 3
                                                    SHL ; stack_depth = 2
                                                    CONST 15 ; stack_depth = 3
                                                    SHR_U ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    OR ; stack_depth = 3
                                                    LOCAL_GET $1 ; stack_depth = 4
                                                    OR ; stack_depth = 3
                                                    SUB ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    CONST 1 ; stack_depth = 3
                                                    SHL ; stack_depth = 2
                                                    LOCAL_GET $6 ; stack_depth = 3
                                                    LOCAL_GET $-1 ; stack_depth = 4
                                                    CONST 21 ; stack_depth = 5
                                                    ADD ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    CONST 1 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    OR ; stack_depth = 2
                                                    CONST 28 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                .block_25_end: ; label = @11 entry depth = 1 ; stack_depth = 2
                                                LOCAL_SET $5 ; stack_depth = 1
                                                CONST 0 ; stack_depth = 2
                                                LOCAL_GET $6 ; stack_depth = 3
                                                SUB ; stack_depth = 2
                                                LOCAL_SET $2 ; stack_depth = 1
                                                .block_26_start: ; label = @12 ; stack_depth = 1
                                                    .block_27_start: ; label = @13 ; stack_depth = 1
                                                        .block_28_start: ; label = @14 ; stack_depth = 1
                                                            .block_29_start: ; label = @15 ; stack_depth = 1
                                                                LOCAL_GET $5 ; stack_depth = 2
                                                                CONST 2 ; stack_depth = 3
                                                                SHL ; stack_depth = 2
                                                                CONST 1384 ; stack_depth = 3
                                                                ADD ; stack_depth = 2
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                                LOCAL_TEE $1 ; stack_depth = 2
                                                                JIF .block_29_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                                CONST 0 ; stack_depth = 2
                                                                LOCAL_SET $-1 ; stack_depth = 1
                                                                JMP .block_28_end ; relative depth = 1 entry depth = 1 ; stack_depth = 1
                                                            .block_29_end: ; label = @14 entry depth = 1 ; stack_depth = 1
                                                            CONST 0 ; stack_depth = 2
                                                            LOCAL_SET $-1 ; stack_depth = 1
                                                            LOCAL_GET $6 ; stack_depth = 2
                                                            CONST 25 ; stack_depth = 3
                                                            LOCAL_GET $5 ; stack_depth = 4
                                                            CONST 1 ; stack_depth = 5
                                                            SHR_U ; stack_depth = 4
                                                            SUB ; stack_depth = 3
                                                            CONST 0 ; stack_depth = 4
                                                            LOCAL_GET $5 ; stack_depth = 5
                                                            CONST 31 ; stack_depth = 6
                                                            NE ; stack_depth = 5
                                                            CALL @select ; stack_depth = 5
                                                            SEEK_SP -2 ; Adjust stack after select ; stack_depth = 3
                                                            SHL ; stack_depth = 2
                                                            LOCAL_SET $0 ; stack_depth = 1
                                                            .loop_2_start: ; label = @15 ; stack_depth = 1
                                                                .block_30_start: ; label = @16 ; stack_depth = 1
                                                                    LOCAL_GET $1 ; stack_depth = 2
                                                                    CONST 4 ; stack_depth = 3
                                                                    ADD ; stack_depth = 2
                                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                                                    CONST -8 ; stack_depth = 3
                                                                    AND ; stack_depth = 2
                                                                    LOCAL_GET $6 ; stack_depth = 3
                                                                    SUB ; stack_depth = 2
                                                                    LOCAL_TEE $4 ; stack_depth = 2
                                                                    LOCAL_GET $2 ; stack_depth = 3
                                                                    GE_U ; stack_depth = 2
                                                                    JIF .block_30_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                                    LOCAL_GET $1 ; stack_depth = 2
                                                                    LOCAL_SET $3 ; stack_depth = 1
                                                                    LOCAL_GET $4 ; stack_depth = 2
                                                                    LOCAL_TEE $2 ; stack_depth = 2
                                                                    JIF .block_30_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                                    CONST 0 ; stack_depth = 2
                                                                    LOCAL_SET $2 ; stack_depth = 1
                                                                    LOCAL_GET $1 ; stack_depth = 2
                                                                    LOCAL_SET $-1 ; stack_depth = 1
                                                                    JMP .block_27_end ; relative depth = 3 entry depth = 1 ; stack_depth = 1
                                                                .block_30_end: ; label = @15 entry depth = 1 ; stack_depth = 1
                                                                LOCAL_GET $-1 ; stack_depth = 2
                                                                LOCAL_GET $1 ; stack_depth = 3
                                                                CONST 20 ; stack_depth = 4
                                                                ADD ; stack_depth = 3
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                                LOCAL_TEE $4 ; stack_depth = 3
                                                                LOCAL_GET $4 ; stack_depth = 4
                                                                LOCAL_GET $1 ; stack_depth = 5
                                                                LOCAL_GET $0 ; stack_depth = 6
                                                                CONST 29 ; stack_depth = 7
                                                                SHR_U ; stack_depth = 6
                                                                CONST 4 ; stack_depth = 7
                                                                AND ; stack_depth = 6
                                                                ADD ; stack_depth = 5
                                                                CONST 16 ; stack_depth = 6
                                                                ADD ; stack_depth = 5
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                                                LOCAL_TEE $1 ; stack_depth = 5
                                                                EQ ; stack_depth = 4
                                                                CALL @select ; stack_depth = 4
                                                                SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                                LOCAL_GET $-1 ; stack_depth = 3
                                                                LOCAL_GET $4 ; stack_depth = 4
                                                                CALL @select ; stack_depth = 4
                                                                SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                                LOCAL_SET $-1 ; stack_depth = 1
                                                                LOCAL_GET $0 ; stack_depth = 2
                                                                CONST 1 ; stack_depth = 3
                                                                SHL ; stack_depth = 2
                                                                LOCAL_SET $0 ; stack_depth = 1
                                                                LOCAL_GET $1 ; stack_depth = 2
                                                                JIF .loop_2_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                            .loop_2_end: ; label = @14 entry depth = 1 ; stack_depth = 1
                                                        .block_28_end: ; label = @13 entry depth = 1 ; stack_depth = 1
                                                        .block_31_start: ; label = @14 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            LOCAL_GET $3 ; stack_depth = 3
                                                            OR ; stack_depth = 2
                                                            JIF .block_31_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                            CONST 0 ; stack_depth = 2
                                                            LOCAL_SET $3 ; stack_depth = 1
                                                            CONST 2 ; stack_depth = 2
                                                            LOCAL_GET $5 ; stack_depth = 3
                                                            SHL ; stack_depth = 2
                                                            LOCAL_TEE $-1 ; stack_depth = 2
                                                            CONST 0 ; stack_depth = 3
                                                            LOCAL_GET $-1 ; stack_depth = 4
                                                            SUB ; stack_depth = 3
                                                            OR ; stack_depth = 2
                                                            LOCAL_GET $8 ; stack_depth = 3
                                                            AND ; stack_depth = 2
                                                            LOCAL_TEE $-1 ; stack_depth = 2
                                                            CONST 0 ; stack_depth = 3
                                                            EQ ; stack_depth = 2
                                                            JIF .block_10_end ; relative depth = 3 entry depth = 0 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            CONST 0 ; stack_depth = 3
                                                            LOCAL_GET $-1 ; stack_depth = 4
                                                            SUB ; stack_depth = 3
                                                            AND ; stack_depth = 2
                                                            CONST 1 ; stack_depth = 3
                                                            SUB ; stack_depth = 2
                                                            LOCAL_TEE $-1 ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 3
                                                            CONST 12 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            CONST 16 ; stack_depth = 4
                                                            AND ; stack_depth = 3
                                                            LOCAL_TEE $-1 ; stack_depth = 3
                                                            SHR_U ; stack_depth = 2
                                                            LOCAL_TEE $1 ; stack_depth = 2
                                                            CONST 5 ; stack_depth = 3
                                                            SHR_U ; stack_depth = 2
                                                            CONST 8 ; stack_depth = 3
                                                            AND ; stack_depth = 2
                                                            LOCAL_TEE $0 ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 3
                                                            OR ; stack_depth = 2
                                                            LOCAL_GET $1 ; stack_depth = 3
                                                            LOCAL_GET $0 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            LOCAL_TEE $-1 ; stack_depth = 3
                                                            CONST 2 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            CONST 4 ; stack_depth = 4
                                                            AND ; stack_depth = 3
                                                            LOCAL_TEE $1 ; stack_depth = 3
                                                            OR ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 3
                                                            LOCAL_GET $1 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            LOCAL_TEE $-1 ; stack_depth = 3
                                                            CONST 1 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            CONST 2 ; stack_depth = 4
                                                            AND ; stack_depth = 3
                                                            LOCAL_TEE $1 ; stack_depth = 3
                                                            OR ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 3
                                                            LOCAL_GET $1 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            LOCAL_TEE $-1 ; stack_depth = 3
                                                            CONST 1 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            CONST 1 ; stack_depth = 4
                                                            AND ; stack_depth = 3
                                                            LOCAL_TEE $1 ; stack_depth = 3
                                                            OR ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 3
                                                            LOCAL_GET $1 ; stack_depth = 4
                                                            SHR_U ; stack_depth = 3
                                                            ADD ; stack_depth = 2
                                                            CONST 2 ; stack_depth = 3
                                                            SHL ; stack_depth = 2
                                                            CONST 1384 ; stack_depth = 3
                                                            ADD ; stack_depth = 2
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                            LOCAL_SET $-1 ; stack_depth = 1
                                                        .block_31_end: ; label = @13 entry depth = 1 ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        CONST 0 ; stack_depth = 3
                                                        EQ ; stack_depth = 2
                                                        JIF .block_26_end ; relative depth = 1 entry depth = 1 ; stack_depth = 1
                                                    .block_27_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                    .loop_3_start: ; label = @13 ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        CONST 4 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                                        CONST -8 ; stack_depth = 3
                                                        AND ; stack_depth = 2
                                                        LOCAL_GET $6 ; stack_depth = 3
                                                        SUB ; stack_depth = 2
                                                        LOCAL_TEE $4 ; stack_depth = 2
                                                        LOCAL_GET $2 ; stack_depth = 3
                                                        LT_U ; stack_depth = 2
                                                        LOCAL_SET $0 ; stack_depth = 1
                                                        .block_32_start: ; label = @14 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            CONST 16 ; stack_depth = 3
                                                            ADD ; stack_depth = 2
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                            LOCAL_TEE $1 ; stack_depth = 2
                                                            JIF .block_32_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                            LOCAL_GET $-1 ; stack_depth = 2
                                                            CONST 20 ; stack_depth = 3
                                                            ADD ; stack_depth = 2
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                            LOCAL_SET $1 ; stack_depth = 1
                                                        .block_32_end: ; label = @13 entry depth = 1 ; stack_depth = 1
                                                        LOCAL_GET $4 ; stack_depth = 2
                                                        LOCAL_GET $2 ; stack_depth = 3
                                                        LOCAL_GET $0 ; stack_depth = 4
                                                        CALL @select ; stack_depth = 4
                                                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                        LOCAL_SET $2 ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        LOCAL_GET $0 ; stack_depth = 4
                                                        CALL @select ; stack_depth = 4
                                                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 2
                                                        LOCAL_SET $3 ; stack_depth = 1
                                                        LOCAL_GET $1 ; stack_depth = 2
                                                        LOCAL_TEE $-1 ; stack_depth = 2
                                                        JIF .loop_3_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                    .loop_3_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                .block_26_end: ; label = @11 entry depth = 1 ; stack_depth = 1
                                                LOCAL_GET $3 ; stack_depth = 2
                                                CONST 0 ; stack_depth = 3
                                                EQ ; stack_depth = 2
                                                JIF .block_10_end ; relative depth = 0 entry depth = 0 ; stack_depth = 1
                                                LOCAL_GET $2 ; stack_depth = 2
                                                CONST 1088 ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_GET $6 ; stack_depth = 4
                                                SUB ; stack_depth = 3
                                                GE_U ; stack_depth = 2
                                                JIF .block_10_end ; relative depth = 0 entry depth = 0 ; stack_depth = 1
                                                LOCAL_GET $3 ; stack_depth = 2
                                                CONST 24 ; stack_depth = 3
                                                ADD ; stack_depth = 2
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 2
                                                LOCAL_SET $5 ; stack_depth = 1
                                                .block_33_start: ; label = @12 ; stack_depth = 1
                                                    LOCAL_GET $3 ; stack_depth = 2
                                                    CONST 12 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $0 ; stack_depth = 2
                                                    LOCAL_GET $3 ; stack_depth = 3
                                                    EQ ; stack_depth = 2
                                                    JIF .block_33_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                    LOCAL_GET $3 ; stack_depth = 2
                                                    CONST 8 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 1
                                                    CONST 1096 ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 1
                                                    LOCAL_GET $-1 ; stack_depth = 2
                                                    CONST 12
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                    LOCAL_GET $0 ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 1
                                                    LOCAL_GET $0 ; stack_depth = 2
                                                    CONST 8
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 1
                                                    JMP .block_2_end ; relative depth = 9 entry depth = 0 ; stack_depth = 1
                                                .block_33_end: ; label = @11 entry depth = 1 ; stack_depth = 1
                                                .block_34_start: ; label = @12 ; stack_depth = 1
                                                    LOCAL_GET $3 ; stack_depth = 2
                                                    CONST 20 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOCAL_TEE $1 ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    JIF .block_34_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                    LOCAL_GET $3 ; stack_depth = 2
                                                    CONST 16 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    EQ ; stack_depth = 2
                                                    JIF .block_8_end ; relative depth = 3 entry depth = 0 ; stack_depth = 1
                                                    LOCAL_GET $3 ; stack_depth = 2
                                                    CONST 16 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOCAL_SET $1 ; stack_depth = 1
                                                .block_34_end: ; label = @11 entry depth = 1 ; stack_depth = 1
                                                .loop_4_start: ; label = @12 ; stack_depth = 1
                                                    LOCAL_GET $1 ; stack_depth = 2
                                                    LOCAL_SET $4 ; stack_depth = 1
                                                    LOCAL_GET $-1 ; stack_depth = 2
                                                    LOCAL_TEE $0 ; stack_depth = 2
                                                    CONST 20 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOCAL_TEE $1 ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    JIF .loop_4_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                    LOCAL_GET $0 ; stack_depth = 2
                                                    CONST 16 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOCAL_SET $1 ; stack_depth = 1
                                                    LOCAL_GET $0 ; stack_depth = 2
                                                    CONST 16 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    JIF .loop_4_start ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                .loop_4_end: ; label = @11 entry depth = 1 ; stack_depth = 1
                                                LOCAL_GET $4 ; stack_depth = 2
                                                CONST 0 ; stack_depth = 3
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                JMP .block_2_end ; relative depth = 8 entry depth = 0 ; stack_depth = 1
                                            .block_10_end: ; label = @10 entry depth = 0 ; stack_depth = 1
                                            .block_35_start: ; label = @11 ; stack_depth = 1
                                                CONST 1088 ; stack_depth = 2
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                LOCAL_TEE $-1 ; stack_depth = 2
                                                LOCAL_GET $6 ; stack_depth = 3
                                                LT_U ; stack_depth = 2
                                                JIF .block_35_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                CONST 1100 ; stack_depth = 2
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                LOCAL_SET $2 ; stack_depth = 1
                                                .block_36_start: ; label = @12 ; stack_depth = 1
                                                    .block_37_start: ; label = @13 ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        LOCAL_GET $6 ; stack_depth = 3
                                                        SUB ; stack_depth = 2
                                                        LOCAL_TEE $1 ; stack_depth = 2
                                                        CONST 16 ; stack_depth = 3
                                                        LT_U ; stack_depth = 2
                                                        JIF .block_37_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                        CONST 1088 ; stack_depth = 2
                                                        LOCAL_GET $1 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        CONST 1100 ; stack_depth = 2
                                                        LOCAL_GET $2 ; stack_depth = 3
                                                        LOCAL_GET $6 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_TEE $0 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        LOCAL_GET $0 ; stack_depth = 2
                                                        CONST 4
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                        LOCAL_GET $1 ; stack_depth = 3
                                                        CONST 1 ; stack_depth = 4
                                                        OR ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 1
                                                        LOCAL_GET $-1 ; stack_depth = 2
                                                        LOCAL_GET $2 ; stack_depth = 3
                                                        ADD ; stack_depth = 2
                                                        LOCAL_GET $1 ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                        LOCAL_GET $2 ; stack_depth = 2
                                                        CONST 4
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                        LOCAL_GET $6 ; stack_depth = 3
                                                        CONST 3 ; stack_depth = 4
                                                        OR ; stack_depth = 3
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 1
                                                        JMP .block_36_end ; relative depth = 1 entry depth = 1 ; stack_depth = 1
                                                    .block_37_end: ; label = @12 entry depth = 1 ; stack_depth = 1
                                                    CONST 1100 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                    CONST 1088 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                    LOCAL_GET $2 ; stack_depth = 2
                                                    CONST 4
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 3 ; stack_depth = 4
                                                    OR ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 1
                                                    LOCAL_GET $-1 ; stack_depth = 2
                                                    LOCAL_GET $2 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    CONST 4 ; stack_depth = 3
                                                    ADD ; stack_depth = 2
                                                    LOCAL_TEE $-1 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                    CONST 1 ; stack_depth = 4
                                                    OR ; stack_depth = 3
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                .block_36_end: ; label = @11 entry depth = 1 ; stack_depth = 1
                                                LOCAL_GET $2 ; stack_depth = 2
                                                CONST 8 ; stack_depth = 3
                                                ADD ; stack_depth = 2
                                                LOCAL_SET $-1 ; stack_depth = 1
                                                JMP .block_0_end ; relative depth = 10 entry depth = 0 ; stack_depth = 1
                                            .block_35_end: ; label = @10 entry depth = 1 ; stack_depth = 1
                                            .block_38_start: ; label = @11 ; stack_depth = 1
                                                CONST 1092 ; stack_depth = 2
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                LOCAL_TEE $0 ; stack_depth = 2
                                                LOCAL_GET $6 ; stack_depth = 3
                                                LE_U ; stack_depth = 2
                                                JIF .block_38_end ; relative depth = 0 entry depth = 1 ; stack_depth = 1
                                                CONST 1092 ; stack_depth = 2
                                                LOCAL_GET $0 ; stack_depth = 3
                                                LOCAL_GET $6 ; stack_depth = 4
                                                SUB ; stack_depth = 3
                                                LOCAL_TEE $2 ; stack_depth = 3
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                CONST 1104 ; stack_depth = 2
                                                CONST 1104 ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_TEE $-1 ; stack_depth = 3
                                                LOCAL_GET $6 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOCAL_TEE $1 ; stack_depth = 3
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
                                                LOCAL_GET $1 ; stack_depth = 2
                                                CONST 4
                                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                LOCAL_GET $2 ; stack_depth = 3
                                                CONST 1 ; stack_depth = 4
                                                OR ; stack_depth = 3
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 1
                                                LOCAL_GET $-1 ; stack_depth = 2
                                                CONST 4
                                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 3
                                                LOCAL_GET $6 ; stack_depth = 3
                                                CONST 3 ; stack_depth = 4
                                                OR ; stack_depth = 3
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 1
                                                LOCAL_GET $-1 ; stack_depth = 2
                                                CONST 8 ; stack_depth = 3
                                                ADD ; stack_depth = 2
                                                LOCAL_SET $-1 ; stack_depth = 1
                                                JMP .block_0_end ; relative depth = 10 entry depth = 0 ; stack_depth = 1
                                            .block_38_end: ; label = @10 entry depth = 1 ; stack_depth = 1
                                            CONST 0 ; stack_depth = 2
                                            LOCAL_SET $-1 ; stack_depth = 1
                                            LOCAL_GET $6 ; stack_depth = 2
                                            CONST 47 ; stack_depth = 3
                                            ADD ; stack_depth = 2
                                            LOCAL_TEE $8 ; stack_depth = 2
                                            .block_39_start: ; label = @11 ; stack_depth = 2
                                                .block_40_start: ; label = @12 ; stack_depth = 2
                                                    CONST 1552 ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                    CONST 0 ; stack_depth = 4
                                                    EQ ; stack_depth = 3
                                                    JIF .block_40_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    CONST 1560 ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                    JMP .block_39_end ; relative depth = 1 entry depth = 2 ; stack_depth = 3
                                                .block_40_end: ; label = @11 entry depth = 2 ; stack_depth = 3
                                                CONST 1564 ; stack_depth = 4
                                                CONST -1 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 1568 ; stack_depth = 4
                                                CONST -1 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 1556 ; stack_depth = 4
                                                CONST 4096 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 1560 ; stack_depth = 4
                                                CONST 4096 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 1552 ; stack_depth = 4
                                                LOCAL_GET $7 ; stack_depth = 5
                                                CONST 12 ; stack_depth = 6
                                                ADD ; stack_depth = 5
                                                CONST -16 ; stack_depth = 6
                                                AND ; stack_depth = 5
                                                CONST 1431655768 ; stack_depth = 6
                                                XOR ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 1572 ; stack_depth = 4
                                                CONST 0 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 1524 ; stack_depth = 4
                                                CONST 0 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                CONST 4096 ; stack_depth = 4
                                            .block_39_end: ; label = @10 entry depth = 2 ; stack_depth = 4
                                            LOCAL_TEE $2 ; stack_depth = 4
                                            ADD ; stack_depth = 3
                                            LOCAL_TEE $4 ; stack_depth = 3
                                            CONST 0 ; stack_depth = 4
                                            LOCAL_GET $2 ; stack_depth = 5
                                            SUB ; stack_depth = 4
                                            LOCAL_TEE $5 ; stack_depth = 4
                                            AND ; stack_depth = 3
                                            LOCAL_TEE $3 ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            LE_U ; stack_depth = 3
                                            JIF .block_0_end ; relative depth = 9 entry depth = 0 ; stack_depth = 2
                                            .block_41_start: ; label = @11 ; stack_depth = 2
                                                CONST 1520 ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_TEE $2 ; stack_depth = 3
                                                CONST 0 ; stack_depth = 4
                                                EQ ; stack_depth = 3
                                                JIF .block_41_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                CONST 1512 ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_TEE $1 ; stack_depth = 3
                                                LOCAL_GET $3 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOCAL_TEE $9 ; stack_depth = 3
                                                LOCAL_GET $1 ; stack_depth = 4
                                                LE_U ; stack_depth = 3
                                                JIF .block_0_end ; relative depth = 10 entry depth = 0 ; stack_depth = 2
                                                LOCAL_GET $2 ; stack_depth = 3
                                                LOCAL_GET $9 ; stack_depth = 4
                                                LT_U ; stack_depth = 3
                                                JIF .block_0_end ; relative depth = 10 entry depth = 0 ; stack_depth = 2
                                            .block_41_end: ; label = @10 entry depth = 2 ; stack_depth = 2
                                            CONST 1524 ; stack_depth = 3
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 } ; stack_depth = 3
                                            CONST 4 ; stack_depth = 4
                                            AND ; stack_depth = 3
                                            JIF .block_5_end ; relative depth = 4 entry depth = 0 ; stack_depth = 2
                                            .block_42_start: ; label = @11 ; stack_depth = 2
                                                .block_43_start: ; label = @12 ; stack_depth = 2
                                                    .block_44_start: ; label = @13 ; stack_depth = 2
                                                        CONST 1104 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        CONST 0 ; stack_depth = 4
                                                        EQ ; stack_depth = 3
                                                        JIF .block_44_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        CONST 1528 ; stack_depth = 3
                                                        LOCAL_SET $-1 ; stack_depth = 2
                                                        .loop_5_start: ; label = @14 ; stack_depth = 2
                                                            .block_45_start: ; label = @15 ; stack_depth = 2
                                                                LOCAL_GET $-1 ; stack_depth = 3
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                                LOCAL_TEE $1 ; stack_depth = 3
                                                                LOCAL_GET $2 ; stack_depth = 4
                                                                GT_U ; stack_depth = 3
                                                                JIF .block_45_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                                LOCAL_GET $1 ; stack_depth = 3
                                                                LOCAL_GET $-1 ; stack_depth = 4
                                                                CONST 4 ; stack_depth = 5
                                                                ADD ; stack_depth = 4
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                                                                ADD ; stack_depth = 3
                                                                LOCAL_GET $2 ; stack_depth = 4
                                                                GT_U ; stack_depth = 3
                                                                JIF .block_43_end ; relative depth = 3 entry depth = 2 ; stack_depth = 2
                                                            .block_45_end: ; label = @14 entry depth = 2 ; stack_depth = 2
                                                            LOCAL_GET $-1 ; stack_depth = 3
                                                            CONST 8 ; stack_depth = 4
                                                            ADD ; stack_depth = 3
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                                            LOCAL_TEE $-1 ; stack_depth = 3
                                                            JIF .loop_5_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        .loop_5_end: ; label = @13 entry depth = 2 ; stack_depth = 2
                                                    .block_44_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    CONST 0 ; stack_depth = 3
                                                    CALL @func_8 ; stack_depth = 3
                                                    LOCAL_TEE $0 ; stack_depth = 3
                                                    CONST -1 ; stack_depth = 4
                                                    EQ ; stack_depth = 3
                                                    JIF .block_6_end ; relative depth = 5 entry depth = 0 ; stack_depth = 2
                                                    LOCAL_GET $6 ; stack_depth = 3
                                                    .block_46_start: ; label = @13 ; stack_depth = 3
                                                        LOCAL_GET $3 ; stack_depth = 4
                                                        CONST 1556 ; stack_depth = 5
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                                        LOCAL_TEE $-1 ; stack_depth = 5
                                                        CONST 1 ; stack_depth = 6
                                                        SUB ; stack_depth = 5
                                                        LOCAL_TEE $2 ; stack_depth = 5
                                                        LOCAL_GET $0 ; stack_depth = 6
                                                        AND ; stack_depth = 5
                                                        CONST 0 ; stack_depth = 6
                                                        EQ ; stack_depth = 5
                                                        JIF .block_46_end ; relative depth = 0 entry depth = 3 ; stack_depth = 4
                                                        SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 3
                                                        LOCAL_GET $3 ; stack_depth = 4
                                                        LOCAL_GET $0 ; stack_depth = 5
                                                        SUB ; stack_depth = 4
                                                        LOCAL_GET $0 ; stack_depth = 5
                                                        LOCAL_GET $2 ; stack_depth = 6
                                                        ADD ; stack_depth = 5
                                                        CONST 0 ; stack_depth = 6
                                                        LOCAL_GET $-1 ; stack_depth = 7
                                                        SUB ; stack_depth = 6
                                                        AND ; stack_depth = 5
                                                        ADD ; stack_depth = 4
                                                    .block_46_end: ; label = @12 entry depth = 3 ; stack_depth = 4
                                                    LOCAL_TEE $4 ; stack_depth = 4
                                                    GE_U ; stack_depth = 3
                                                    JIF .block_6_end ; relative depth = 5 entry depth = 0 ; stack_depth = 2
                                                    LOCAL_GET $4 ; stack_depth = 3
                                                    CONST 2147483646 ; stack_depth = 4
                                                    GT_U ; stack_depth = 3
                                                    JIF .block_6_end ; relative depth = 5 entry depth = 0 ; stack_depth = 2
                                                    .block_47_start: ; label = @13 ; stack_depth = 2
                                                        CONST 1520 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        CONST 0 ; stack_depth = 4
                                                        EQ ; stack_depth = 3
                                                        JIF .block_47_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        CONST 1512 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        LOCAL_GET $4 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_TEE $1 ; stack_depth = 3
                                                        LOCAL_GET $2 ; stack_depth = 4
                                                        LE_U ; stack_depth = 3
                                                        JIF .block_6_end ; relative depth = 6 entry depth = 0 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        LOCAL_GET $1 ; stack_depth = 4
                                                        LT_U ; stack_depth = 3
                                                        JIF .block_6_end ; relative depth = 6 entry depth = 0 ; stack_depth = 2
                                                    .block_47_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $4 ; stack_depth = 3
                                                    CALL @func_8 ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    LOCAL_GET $0 ; stack_depth = 4
                                                    NE ; stack_depth = 3
                                                    JIF .block_42_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                    JMP .block_4_end ; relative depth = 7 entry depth = 0 ; stack_depth = 2
                                                .block_43_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $4 ; stack_depth = 3
                                                LOCAL_GET $0 ; stack_depth = 4
                                                SUB ; stack_depth = 3
                                                LOCAL_GET $5 ; stack_depth = 4
                                                AND ; stack_depth = 3
                                                LOCAL_TEE $4 ; stack_depth = 3
                                                CONST 2147483646 ; stack_depth = 4
                                                GT_U ; stack_depth = 3
                                                JIF .block_6_end ; relative depth = 4 entry depth = 0 ; stack_depth = 2
                                                LOCAL_GET $4 ; stack_depth = 3
                                                CALL @func_8 ; stack_depth = 3
                                                LOCAL_TEE $0 ; stack_depth = 3
                                                LOCAL_GET $-1 ; stack_depth = 4
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                                LOCAL_GET $-1 ; stack_depth = 5
                                                CONST 4 ; stack_depth = 6
                                                ADD ; stack_depth = 5
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
                                                ADD ; stack_depth = 4
                                                EQ ; stack_depth = 3
                                                JIF .block_7_end ; relative depth = 3 entry depth = 0 ; stack_depth = 2
                                                LOCAL_GET $0 ; stack_depth = 3
                                                LOCAL_SET $-1 ; stack_depth = 2
                                            .block_42_end: ; label = @10 entry depth = 2 ; stack_depth = 2
                                            .block_48_start: ; label = @11 ; stack_depth = 2
                                                LOCAL_GET $-1 ; stack_depth = 3
                                                CONST -1 ; stack_depth = 4
                                                EQ ; stack_depth = 3
                                                JIF .block_48_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $6 ; stack_depth = 3
                                                CONST 48 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOCAL_GET $4 ; stack_depth = 4
                                                LE_U ; stack_depth = 3
                                                JIF .block_48_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                .block_49_start: ; label = @12 ; stack_depth = 2
                                                    CONST 1560 ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    LOCAL_GET $8 ; stack_depth = 4
                                                    LOCAL_GET $4 ; stack_depth = 5
                                                    SUB ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    CONST 0 ; stack_depth = 4
                                                    LOCAL_GET $2 ; stack_depth = 5
                                                    SUB ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    CONST 2147483646 ; stack_depth = 4
                                                    LE_U ; stack_depth = 3
                                                    JIF .block_49_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOCAL_SET $0 ; stack_depth = 2
                                                    JMP .block_4_end ; relative depth = 7 entry depth = 0 ; stack_depth = 2
                                                .block_49_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                .block_50_start: ; label = @12 ; stack_depth = 2
                                                    LOCAL_GET $2 ; stack_depth = 3
                                                    CALL @func_8 ; stack_depth = 3
                                                    CONST -1 ; stack_depth = 4
                                                    EQ ; stack_depth = 3
                                                    JIF .block_50_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $2 ; stack_depth = 3
                                                    LOCAL_GET $4 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    LOCAL_SET $4 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOCAL_SET $0 ; stack_depth = 2
                                                    JMP .block_4_end ; relative depth = 7 entry depth = 0 ; stack_depth = 2
                                                .block_50_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                CONST 0 ; stack_depth = 3
                                                LOCAL_GET $4 ; stack_depth = 4
                                                SUB ; stack_depth = 3
                                                CALL @func_8 ; stack_depth = 3
                                                SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 2
                                                JMP .block_6_end ; relative depth = 4 entry depth = 0 ; stack_depth = 2
                                            .block_48_end: ; label = @10 entry depth = 2 ; stack_depth = 2
                                            LOCAL_GET $-1 ; stack_depth = 3
                                            LOCAL_SET $0 ; stack_depth = 2
                                            LOCAL_GET $-1 ; stack_depth = 3
                                            CONST -1 ; stack_depth = 4
                                            NE ; stack_depth = 3
                                            JIF .block_4_end ; relative depth = 5 entry depth = 0 ; stack_depth = 2
                                            JMP .block_6_end ; relative depth = 3 entry depth = 0 ; stack_depth = 2
                                        .block_9_end: ; label = @9 entry depth = 0 ; stack_depth = 2
                                        CONST 0 ; stack_depth = 3
                                        LOCAL_SET $3 ; stack_depth = 2
                                        JMP .block_1_end ; relative depth = 7 entry depth = 0 ; stack_depth = 2
                                    .block_8_end: ; label = @8 entry depth = 0 ; stack_depth = 2
                                    CONST 0 ; stack_depth = 3
                                    LOCAL_SET $0 ; stack_depth = 2
                                    JMP .block_2_end ; relative depth = 5 entry depth = 0 ; stack_depth = 2
                                .block_7_end: ; label = @7 entry depth = 0 ; stack_depth = 2
                                LOCAL_GET $0 ; stack_depth = 3
                                CONST -1 ; stack_depth = 4
                                NE ; stack_depth = 3
                                JIF .block_4_end ; relative depth = 2 entry depth = 0 ; stack_depth = 2
                            .block_6_end: ; label = @6 entry depth = 0 ; stack_depth = 2
                            CONST 1524 ; stack_depth = 3
                            CONST 1524 ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                            CONST 4 ; stack_depth = 5
                            OR ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                        .block_5_end: ; label = @5 entry depth = 0 ; stack_depth = 2
                        LOCAL_GET $3 ; stack_depth = 3
                        CONST 2147483646 ; stack_depth = 4
                        GT_U ; stack_depth = 3
                        JIF .block_3_end ; relative depth = 1 entry depth = 0 ; stack_depth = 2
                        LOCAL_GET $3 ; stack_depth = 3
                        CALL @func_8 ; stack_depth = 3
                        LOCAL_SET $0 ; stack_depth = 2
                        CONST 0 ; stack_depth = 3
                        CALL @func_8 ; stack_depth = 3
                        LOCAL_SET $-1 ; stack_depth = 2
                        LOCAL_GET $0 ; stack_depth = 3
                        CONST -1 ; stack_depth = 4
                        EQ ; stack_depth = 3
                        JIF .block_3_end ; relative depth = 1 entry depth = 0 ; stack_depth = 2
                        LOCAL_GET $-1 ; stack_depth = 3
                        CONST -1 ; stack_depth = 4
                        EQ ; stack_depth = 3
                        JIF .block_3_end ; relative depth = 1 entry depth = 0 ; stack_depth = 2
                        LOCAL_GET $-1 ; stack_depth = 3
                        LOCAL_GET $0 ; stack_depth = 4
                        LE_U ; stack_depth = 3
                        JIF .block_3_end ; relative depth = 1 entry depth = 0 ; stack_depth = 2
                        LOCAL_GET $-1 ; stack_depth = 3
                        LOCAL_GET $0 ; stack_depth = 4
                        SUB ; stack_depth = 3
                        LOCAL_TEE $4 ; stack_depth = 3
                        LOCAL_GET $6 ; stack_depth = 4
                        CONST 40 ; stack_depth = 5
                        ADD ; stack_depth = 4
                        LE_U ; stack_depth = 3
                        JIF .block_3_end ; relative depth = 1 entry depth = 0 ; stack_depth = 2
                    .block_4_end: ; label = @4 entry depth = 0 ; stack_depth = 2
                    CONST 1512 ; stack_depth = 3
                    CONST 1512 ; stack_depth = 4
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $4 ; stack_depth = 5
                    ADD ; stack_depth = 4
                    LOCAL_TEE $-1 ; stack_depth = 4
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                    .block_51_start: ; label = @5 ; stack_depth = 2
                        LOCAL_GET $-1 ; stack_depth = 3
                        CONST 1516 ; stack_depth = 4
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                        LE_U ; stack_depth = 3
                        JIF .block_51_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                        CONST 1516 ; stack_depth = 3
                        LOCAL_GET $-1 ; stack_depth = 4
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                    .block_51_end: ; label = @4 entry depth = 2 ; stack_depth = 2
                    .block_52_start: ; label = @5 ; stack_depth = 2
                        .block_53_start: ; label = @6 ; stack_depth = 2
                            .block_54_start: ; label = @7 ; stack_depth = 2
                                .block_55_start: ; label = @8 ; stack_depth = 2
                                    CONST 1104 ; stack_depth = 3
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    LOCAL_TEE $2 ; stack_depth = 3
                                    CONST 0 ; stack_depth = 4
                                    EQ ; stack_depth = 3
                                    JIF .block_55_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                    CONST 1528 ; stack_depth = 3
                                    LOCAL_SET $-1 ; stack_depth = 2
                                    .loop_6_start: ; label = @9 ; stack_depth = 2
                                        LOCAL_GET $0 ; stack_depth = 3
                                        LOCAL_GET $-1 ; stack_depth = 4
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                        LOCAL_TEE $1 ; stack_depth = 4
                                        LOCAL_GET $-1 ; stack_depth = 5
                                        CONST 4 ; stack_depth = 6
                                        ADD ; stack_depth = 5
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
                                        LOCAL_TEE $3 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        EQ ; stack_depth = 3
                                        JIF .block_54_end ; relative depth = 2 entry depth = 2 ; stack_depth = 2
                                        LOCAL_GET $-1 ; stack_depth = 3
                                        CONST 8 ; stack_depth = 4
                                        ADD ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                        LOCAL_TEE $-1 ; stack_depth = 3
                                        JIF .loop_6_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                        JMP .block_53_end ; relative depth = 3 entry depth = 2 ; stack_depth = 2
                                    .loop_6_end: ; label = @8 entry depth = 2 ; stack_depth = 2
                                    EXIT ; Unreachable ; stack_depth = 2
                                .block_55_end: ; label = @7 entry depth = 2 ; stack_depth = 2
                                .block_56_start: ; label = @8 ; stack_depth = 2
                                    .block_57_start: ; label = @9 ; stack_depth = 2
                                        CONST 1096 ; stack_depth = 3
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                        LOCAL_TEE $-1 ; stack_depth = 3
                                        CONST 0 ; stack_depth = 4
                                        EQ ; stack_depth = 3
                                        JIF .block_57_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                        LOCAL_GET $-1 ; stack_depth = 3
                                        LOCAL_GET $0 ; stack_depth = 4
                                        LE_U ; stack_depth = 3
                                        JIF .block_56_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                    .block_57_end: ; label = @8 entry depth = 2 ; stack_depth = 2
                                    CONST 1096 ; stack_depth = 3
                                    LOCAL_GET $0 ; stack_depth = 4
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                .block_56_end: ; label = @7 entry depth = 2 ; stack_depth = 2
                                CONST 0 ; stack_depth = 3
                                LOCAL_SET $-1 ; stack_depth = 2
                                CONST 1532 ; stack_depth = 3
                                LOCAL_GET $4 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                CONST 1528 ; stack_depth = 3
                                LOCAL_GET $0 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                CONST 1112 ; stack_depth = 3
                                CONST -1 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                CONST 1116 ; stack_depth = 3
                                CONST 1552 ; stack_depth = 4
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                CONST 1540 ; stack_depth = 3
                                CONST 0 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                .loop_7_start: ; label = @8 ; stack_depth = 2
                                    LOCAL_GET $-1 ; stack_depth = 3
                                    CONST 3 ; stack_depth = 4
                                    SHL ; stack_depth = 3
                                    LOCAL_TEE $2 ; stack_depth = 3
                                    CONST 1120 ; stack_depth = 4
                                    ADD ; stack_depth = 3
                                    LOCAL_SET $1 ; stack_depth = 2
                                    LOCAL_GET $2 ; stack_depth = 3
                                    CONST 1128 ; stack_depth = 4
                                    ADD ; stack_depth = 3
                                    LOCAL_GET $1 ; stack_depth = 4
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                    LOCAL_GET $2 ; stack_depth = 3
                                    CONST 1132 ; stack_depth = 4
                                    ADD ; stack_depth = 3
                                    LOCAL_GET $1 ; stack_depth = 4
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                    LOCAL_GET $-1 ; stack_depth = 3
                                    CONST 1 ; stack_depth = 4
                                    ADD ; stack_depth = 3
                                    LOCAL_TEE $-1 ; stack_depth = 3
                                    CONST 32 ; stack_depth = 4
                                    NE ; stack_depth = 3
                                    JIF .loop_7_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                .loop_7_end: ; label = @7 entry depth = 2 ; stack_depth = 2
                                CONST 1104 ; stack_depth = 3
                                LOCAL_GET $0 ; stack_depth = 4
                                CONST -8 ; stack_depth = 5
                                LOCAL_GET $0 ; stack_depth = 6
                                SUB ; stack_depth = 5
                                CONST 7 ; stack_depth = 6
                                AND ; stack_depth = 5
                                CONST 0 ; stack_depth = 6
                                LOCAL_GET $0 ; stack_depth = 7
                                CONST 8 ; stack_depth = 8
                                ADD ; stack_depth = 7
                                CONST 7 ; stack_depth = 8
                                AND ; stack_depth = 7
                                CALL @select ; stack_depth = 7
                                SEEK_SP -2 ; Adjust stack after select ; stack_depth = 5
                                LOCAL_TEE $-1 ; stack_depth = 5
                                ADD ; stack_depth = 4
                                LOCAL_TEE $2 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                CONST 1092 ; stack_depth = 3
                                LOCAL_GET $4 ; stack_depth = 4
                                LOCAL_GET $-1 ; stack_depth = 5
                                SUB ; stack_depth = 4
                                CONST 40 ; stack_depth = 5
                                SUB ; stack_depth = 4
                                LOCAL_TEE $-1 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                LOCAL_GET $2 ; stack_depth = 3
                                CONST 4
                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                LOCAL_GET $-1 ; stack_depth = 4
                                CONST 1 ; stack_depth = 5
                                OR ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                LOCAL_GET $0 ; stack_depth = 3
                                LOCAL_GET $4 ; stack_depth = 4
                                ADD ; stack_depth = 3
                                CONST 36 ; stack_depth = 4
                                SUB ; stack_depth = 3
                                CONST 40 ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                CONST 1108 ; stack_depth = 3
                                CONST 1568 ; stack_depth = 4
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                JMP .block_52_end ; relative depth = 2 entry depth = 2 ; stack_depth = 2
                            .block_54_end: ; label = @6 entry depth = 2 ; stack_depth = 2
                            LOCAL_GET $-1 ; stack_depth = 3
                            CONST 12 ; stack_depth = 4
                            ADD ; stack_depth = 3
                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 12, memory: 0 } ; stack_depth = 3
                            CONST 8 ; stack_depth = 4
                            AND ; stack_depth = 3
                            JIF .block_53_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                            LOCAL_GET $1 ; stack_depth = 3
                            LOCAL_GET $2 ; stack_depth = 4
                            GT_U ; stack_depth = 3
                            JIF .block_53_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                            LOCAL_GET $0 ; stack_depth = 3
                            LOCAL_GET $2 ; stack_depth = 4
                            LE_U ; stack_depth = 3
                            JIF .block_53_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                            LOCAL_GET $-1 ; stack_depth = 3
                            CONST 4
                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                            LOCAL_GET $3 ; stack_depth = 4
                            LOCAL_GET $4 ; stack_depth = 5
                            ADD ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                            CONST 1104 ; stack_depth = 3
                            LOCAL_GET $2 ; stack_depth = 4
                            CONST -8 ; stack_depth = 5
                            LOCAL_GET $2 ; stack_depth = 6
                            SUB ; stack_depth = 5
                            CONST 7 ; stack_depth = 6
                            AND ; stack_depth = 5
                            CONST 0 ; stack_depth = 6
                            LOCAL_GET $2 ; stack_depth = 7
                            CONST 8 ; stack_depth = 8
                            ADD ; stack_depth = 7
                            CONST 7 ; stack_depth = 8
                            AND ; stack_depth = 7
                            CALL @select ; stack_depth = 7
                            SEEK_SP -2 ; Adjust stack after select ; stack_depth = 5
                            LOCAL_TEE $-1 ; stack_depth = 5
                            ADD ; stack_depth = 4
                            LOCAL_TEE $1 ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                            CONST 1092 ; stack_depth = 3
                            CONST 1092 ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                            LOCAL_GET $4 ; stack_depth = 5
                            ADD ; stack_depth = 4
                            LOCAL_TEE $0 ; stack_depth = 4
                            LOCAL_GET $-1 ; stack_depth = 5
                            SUB ; stack_depth = 4
                            LOCAL_TEE $-1 ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                            LOCAL_GET $1 ; stack_depth = 3
                            CONST 4
                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                            LOCAL_GET $-1 ; stack_depth = 4
                            CONST 1 ; stack_depth = 5
                            OR ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                            LOCAL_GET $0 ; stack_depth = 3
                            LOCAL_GET $2 ; stack_depth = 4
                            ADD ; stack_depth = 3
                            CONST 4 ; stack_depth = 4
                            ADD ; stack_depth = 3
                            CONST 40 ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                            CONST 1108 ; stack_depth = 3
                            CONST 1568 ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                            JMP .block_52_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                        .block_53_end: ; label = @5 entry depth = 2 ; stack_depth = 2
                        .block_58_start: ; label = @6 ; stack_depth = 2
                            LOCAL_GET $0 ; stack_depth = 3
                            CONST 1096 ; stack_depth = 4
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                            LOCAL_TEE $5 ; stack_depth = 4
                            GE_U ; stack_depth = 3
                            JIF .block_58_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                            CONST 1096 ; stack_depth = 3
                            LOCAL_GET $0 ; stack_depth = 4
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                            LOCAL_GET $0 ; stack_depth = 3
                            LOCAL_SET $5 ; stack_depth = 2
                        .block_58_end: ; label = @5 entry depth = 2 ; stack_depth = 2
                        LOCAL_GET $0 ; stack_depth = 3
                        LOCAL_GET $4 ; stack_depth = 4
                        ADD ; stack_depth = 3
                        LOCAL_SET $3 ; stack_depth = 2
                        CONST 1528 ; stack_depth = 3
                        LOCAL_SET $-1 ; stack_depth = 2
                        .block_59_start: ; label = @6 ; stack_depth = 2
                            .block_60_start: ; label = @7 ; stack_depth = 2
                                .block_61_start: ; label = @8 ; stack_depth = 2
                                    .block_62_start: ; label = @9 ; stack_depth = 2
                                        .block_63_start: ; label = @10 ; stack_depth = 2
                                            .block_64_start: ; label = @11 ; stack_depth = 2
                                                .block_65_start: ; label = @12 ; stack_depth = 2
                                                    .loop_8_start: ; label = @13 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_GET $3 ; stack_depth = 4
                                                        EQ ; stack_depth = 3
                                                        JIF .block_65_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        CONST 8 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        JIF .loop_8_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        JMP .block_64_end ; relative depth = 2 entry depth = 2 ; stack_depth = 2
                                                    .loop_8_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    EXIT ; Unreachable ; stack_depth = 2
                                                .block_65_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $-1 ; stack_depth = 3
                                                CONST 12 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 12, memory: 0 } ; stack_depth = 3
                                                CONST 8 ; stack_depth = 4
                                                AND ; stack_depth = 3
                                                CONST 0 ; stack_depth = 4
                                                EQ ; stack_depth = 3
                                                JIF .block_63_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                            .block_64_end: ; label = @10 entry depth = 2 ; stack_depth = 2
                                            CONST 1528 ; stack_depth = 3
                                            LOCAL_SET $-1 ; stack_depth = 2
                                            .loop_9_start: ; label = @11 ; stack_depth = 2
                                                .block_66_start: ; label = @12 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                    LOCAL_TEE $1 ; stack_depth = 3
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    GT_U ; stack_depth = 3
                                                    JIF .block_66_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $1 ; stack_depth = 3
                                                    LOCAL_GET $-1 ; stack_depth = 4
                                                    CONST 4 ; stack_depth = 5
                                                    ADD ; stack_depth = 4
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    LOCAL_TEE $1 ; stack_depth = 3
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    GT_U ; stack_depth = 3
                                                    JIF .block_62_end ; relative depth = 3 entry depth = 2 ; stack_depth = 2
                                                .block_66_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $-1 ; stack_depth = 3
                                                CONST 8 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                                LOCAL_SET $-1 ; stack_depth = 2
                                                JMP .loop_9_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                            .loop_9_end: ; label = @10 entry depth = 2 ; stack_depth = 2
                                            EXIT ; Unreachable ; stack_depth = 2
                                        .block_63_end: ; label = @9 entry depth = 2 ; stack_depth = 2
                                        LOCAL_GET $-1 ; stack_depth = 3
                                        LOCAL_GET $0 ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                        LOCAL_GET $-1 ; stack_depth = 3
                                        CONST 4
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                        LOCAL_GET $-1 ; stack_depth = 4
                                        CONST 4 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                                        LOCAL_GET $4 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                        LOCAL_GET $0 ; stack_depth = 3
                                        CONST -8 ; stack_depth = 4
                                        LOCAL_GET $0 ; stack_depth = 5
                                        SUB ; stack_depth = 4
                                        CONST 7 ; stack_depth = 5
                                        AND ; stack_depth = 4
                                        CONST 0 ; stack_depth = 5
                                        LOCAL_GET $0 ; stack_depth = 6
                                        CONST 8 ; stack_depth = 7
                                        ADD ; stack_depth = 6
                                        CONST 7 ; stack_depth = 7
                                        AND ; stack_depth = 6
                                        CALL @select ; stack_depth = 6
                                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 4
                                        ADD ; stack_depth = 3
                                        LOCAL_TEE $4 ; stack_depth = 3
                                        CONST 4
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                        LOCAL_GET $6 ; stack_depth = 4
                                        CONST 3 ; stack_depth = 5
                                        OR ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                        LOCAL_GET $3 ; stack_depth = 3
                                        CONST -8 ; stack_depth = 4
                                        LOCAL_GET $3 ; stack_depth = 5
                                        SUB ; stack_depth = 4
                                        CONST 7 ; stack_depth = 5
                                        AND ; stack_depth = 4
                                        CONST 0 ; stack_depth = 5
                                        LOCAL_GET $3 ; stack_depth = 6
                                        CONST 8 ; stack_depth = 7
                                        ADD ; stack_depth = 6
                                        CONST 7 ; stack_depth = 7
                                        AND ; stack_depth = 6
                                        CALL @select ; stack_depth = 6
                                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 4
                                        ADD ; stack_depth = 3
                                        LOCAL_TEE $3 ; stack_depth = 3
                                        LOCAL_GET $4 ; stack_depth = 4
                                        LOCAL_GET $6 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOCAL_TEE $6 ; stack_depth = 4
                                        SUB ; stack_depth = 3
                                        LOCAL_SET $1 ; stack_depth = 2
                                        .block_67_start: ; label = @10 ; stack_depth = 2
                                            LOCAL_GET $2 ; stack_depth = 3
                                            LOCAL_GET $3 ; stack_depth = 4
                                            NE ; stack_depth = 3
                                            JIF .block_67_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                            CONST 1104 ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                            CONST 1092 ; stack_depth = 3
                                            CONST 1092 ; stack_depth = 4
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                            LOCAL_GET $1 ; stack_depth = 5
                                            ADD ; stack_depth = 4
                                            LOCAL_TEE $-1 ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                            LOCAL_GET $6 ; stack_depth = 3
                                            CONST 4
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                            LOCAL_GET $-1 ; stack_depth = 4
                                            CONST 1 ; stack_depth = 5
                                            OR ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                            JMP .block_60_end ; relative depth = 3 entry depth = 2 ; stack_depth = 2
                                        .block_67_end: ; label = @9 entry depth = 2 ; stack_depth = 2
                                        .block_68_start: ; label = @10 ; stack_depth = 2
                                            CONST 1100 ; stack_depth = 3
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                            LOCAL_GET $3 ; stack_depth = 4
                                            NE ; stack_depth = 3
                                            JIF .block_68_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                            CONST 1100 ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                            CONST 1088 ; stack_depth = 3
                                            CONST 1088 ; stack_depth = 4
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                            LOCAL_GET $1 ; stack_depth = 5
                                            ADD ; stack_depth = 4
                                            LOCAL_TEE $-1 ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                            LOCAL_GET $6 ; stack_depth = 3
                                            CONST 4
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                            LOCAL_GET $-1 ; stack_depth = 4
                                            CONST 1 ; stack_depth = 5
                                            OR ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                            LOCAL_GET $-1 ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            ADD ; stack_depth = 3
                                            LOCAL_GET $-1 ; stack_depth = 4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                            JMP .block_60_end ; relative depth = 3 entry depth = 2 ; stack_depth = 2
                                        .block_68_end: ; label = @9 entry depth = 2 ; stack_depth = 2
                                        .block_69_start: ; label = @10 ; stack_depth = 2
                                            LOCAL_GET $3 ; stack_depth = 3
                                            CONST 4 ; stack_depth = 4
                                            ADD ; stack_depth = 3
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                            LOCAL_TEE $-1 ; stack_depth = 3
                                            CONST 3 ; stack_depth = 4
                                            AND ; stack_depth = 3
                                            CONST 1 ; stack_depth = 4
                                            NE ; stack_depth = 3
                                            JIF .block_69_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                            LOCAL_GET $-1 ; stack_depth = 3
                                            CONST -8 ; stack_depth = 4
                                            AND ; stack_depth = 3
                                            LOCAL_SET $8 ; stack_depth = 2
                                            .block_70_start: ; label = @11 ; stack_depth = 2
                                                .block_71_start: ; label = @12 ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 255 ; stack_depth = 4
                                                    GT_U ; stack_depth = 3
                                                    JIF .block_71_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $3 ; stack_depth = 3
                                                    CONST 8 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                                    LOCAL_TEE $2 ; stack_depth = 3
                                                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 3 ; stack_depth = 4
                                                    SHR_U ; stack_depth = 3
                                                    LOCAL_TEE $5 ; stack_depth = 3
                                                    CONST 3 ; stack_depth = 4
                                                    SHL ; stack_depth = 3
                                                    CONST 1120 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    LOCAL_TEE $0 ; stack_depth = 3
                                                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 2
                                                    .block_72_start: ; label = @13 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        CONST 12 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        LOCAL_GET $2 ; stack_depth = 4
                                                        NE ; stack_depth = 3
                                                        JIF .block_72_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        CONST 1080 ; stack_depth = 3
                                                        CONST 1080 ; stack_depth = 4
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                                        CONST -2 ; stack_depth = 5
                                                        LOCAL_GET $5 ; stack_depth = 6
                                                        CALL @func_22 ; stack_depth = 6
                                                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1) ; stack_depth = 5
                                                        AND ; stack_depth = 4
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        JMP .block_70_end ; relative depth = 2 entry depth = 2 ; stack_depth = 2
                                                    .block_72_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $2 ; stack_depth = 3
                                                    CONST 12
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                    LOCAL_GET $-1 ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 8
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                    LOCAL_GET $2 ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 2
                                                    JMP .block_70_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                .block_71_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $3 ; stack_depth = 3
                                                CONST 24 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 3
                                                LOCAL_SET $9 ; stack_depth = 2
                                                .block_73_start: ; label = @12 ; stack_depth = 2
                                                    .block_74_start: ; label = @13 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        CONST 12 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $0 ; stack_depth = 3
                                                        LOCAL_GET $3 ; stack_depth = 4
                                                        EQ ; stack_depth = 3
                                                        JIF .block_74_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        CONST 8 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                                        LOCAL_SET $-1 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        CONST 12
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                        LOCAL_GET $0 ; stack_depth = 4
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 2
                                                        LOCAL_GET $0 ; stack_depth = 3
                                                        CONST 8
                                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                        LOCAL_GET $-1 ; stack_depth = 4
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 2
                                                        JMP .block_73_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                    .block_74_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    .block_75_start: ; label = @13 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        CONST 20 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        JIF .block_75_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        CONST 16 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        JIF .block_75_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        CONST 0 ; stack_depth = 3
                                                        LOCAL_SET $0 ; stack_depth = 2
                                                        JMP .block_73_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                    .block_75_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    .loop_10_start: ; label = @13 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        LOCAL_SET $5 ; stack_depth = 2
                                                        LOCAL_GET $2 ; stack_depth = 3
                                                        LOCAL_TEE $0 ; stack_depth = 3
                                                        CONST 20 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        JIF .loop_10_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        LOCAL_GET $0 ; stack_depth = 3
                                                        CONST 16 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_SET $-1 ; stack_depth = 2
                                                        LOCAL_GET $0 ; stack_depth = 3
                                                        CONST 16 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        JIF .loop_10_start ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    .loop_10_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $5 ; stack_depth = 3
                                                    CONST 0 ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                .block_73_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $9 ; stack_depth = 3
                                                CONST 0 ; stack_depth = 4
                                                EQ ; stack_depth = 3
                                                JIF .block_70_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                .block_76_start: ; label = @12 ; stack_depth = 2
                                                    .block_77_start: ; label = @13 ; stack_depth = 2
                                                        LOCAL_GET $3 ; stack_depth = 3
                                                        CONST 28 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 } ; stack_depth = 3
                                                        LOCAL_TEE $2 ; stack_depth = 3
                                                        CONST 2 ; stack_depth = 4
                                                        SHL ; stack_depth = 3
                                                        CONST 1384 ; stack_depth = 4
                                                        ADD ; stack_depth = 3
                                                        LOCAL_TEE $-1 ; stack_depth = 3
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                        LOCAL_GET $3 ; stack_depth = 4
                                                        NE ; stack_depth = 3
                                                        JIF .block_77_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                        LOCAL_GET $-1 ; stack_depth = 3
                                                        LOCAL_GET $0 ; stack_depth = 4
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        LOCAL_GET $0 ; stack_depth = 3
                                                        JIF .block_76_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                        CONST 1084 ; stack_depth = 3
                                                        CONST 1084 ; stack_depth = 4
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                                        CONST -2 ; stack_depth = 5
                                                        LOCAL_GET $2 ; stack_depth = 6
                                                        CALL @func_22 ; stack_depth = 6
                                                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1) ; stack_depth = 5
                                                        AND ; stack_depth = 4
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                        JMP .block_70_end ; relative depth = 2 entry depth = 2 ; stack_depth = 2
                                                    .block_77_end: ; label = @12 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $9 ; stack_depth = 3
                                                    CONST 16 ; stack_depth = 4
                                                    CONST 20 ; stack_depth = 5
                                                    LOCAL_GET $9 ; stack_depth = 6
                                                    CONST 16 ; stack_depth = 7
                                                    ADD ; stack_depth = 6
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 6
                                                    LOCAL_GET $3 ; stack_depth = 7
                                                    EQ ; stack_depth = 6
                                                    CALL @select ; stack_depth = 6
                                                    SEEK_SP -2 ; Adjust stack after select ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    LOCAL_GET $0 ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_GET $0 ; stack_depth = 3
                                                    CONST 0 ; stack_depth = 4
                                                    EQ ; stack_depth = 3
                                                    JIF .block_70_end ; relative depth = 1 entry depth = 2 ; stack_depth = 2
                                                .block_76_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $0 ; stack_depth = 3
                                                CONST 24
                                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                LOCAL_GET $9 ; stack_depth = 4
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 2
                                                .block_78_start: ; label = @12 ; stack_depth = 2
                                                    LOCAL_GET $3 ; stack_depth = 3
                                                    CONST 16 ; stack_depth = 4
                                                    ADD ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 3
                                                    LOCAL_TEE $-1 ; stack_depth = 3
                                                    CONST 0 ; stack_depth = 4
                                                    EQ ; stack_depth = 3
                                                    JIF .block_78_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    LOCAL_GET $0 ; stack_depth = 3
                                                    CONST 16
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                    LOCAL_GET $-1 ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    CONST 24
                                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                    LOCAL_GET $0 ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 2
                                                .block_78_end: ; label = @11 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $3 ; stack_depth = 3
                                                CONST 20 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 } ; stack_depth = 3
                                                LOCAL_TEE $-1 ; stack_depth = 3
                                                CONST 0 ; stack_depth = 4
                                                EQ ; stack_depth = 3
                                                JIF .block_70_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                LOCAL_GET $0 ; stack_depth = 3
                                                CONST 20 ; stack_depth = 4
                                                ADD ; stack_depth = 3
                                                LOCAL_GET $-1 ; stack_depth = 4
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                LOCAL_GET $-1 ; stack_depth = 3
                                                CONST 24
                                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                                LOCAL_GET $0 ; stack_depth = 4
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 2
                                            .block_70_end: ; label = @10 entry depth = 2 ; stack_depth = 2
                                            LOCAL_GET $1 ; stack_depth = 3
                                            LOCAL_GET $8 ; stack_depth = 4
                                            ADD ; stack_depth = 3
                                            LOCAL_SET $1 ; stack_depth = 2
                                            LOCAL_GET $3 ; stack_depth = 3
                                            LOCAL_GET $8 ; stack_depth = 4
                                            ADD ; stack_depth = 3
                                            LOCAL_SET $3 ; stack_depth = 2
                                        .block_69_end: ; label = @9 entry depth = 2 ; stack_depth = 2
                                        LOCAL_GET $3 ; stack_depth = 3
                                        CONST 4
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                        LOCAL_GET $3 ; stack_depth = 4
                                        CONST 4 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                                        CONST -2 ; stack_depth = 5
                                        AND ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                        LOCAL_GET $6 ; stack_depth = 3
                                        CONST 4
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 4
                                        LOCAL_GET $1 ; stack_depth = 4
                                        CONST 1 ; stack_depth = 5
                                        OR ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 2
                                        LOCAL_GET $1 ; stack_depth = 3
                                        LOCAL_GET $6 ; stack_depth = 4
                                        ADD ; stack_depth = 3
                                        LOCAL_GET $1 ; stack_depth = 4
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                        .block_79_start: ; label = @10 ; stack_depth = 2
                                            LOCAL_GET $1 ; stack_depth = 3
                                            CONST 255 ; stack_depth = 4
                                            GT_U ; stack_depth = 3
                                            JIF .block_79_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                            LOCAL_GET $1 ; stack_depth = 3
                                            CONST 3 ; stack_depth = 4
                                            SHR_U ; stack_depth = 3
                                            LOCAL_TEE $2 ; stack_depth = 3
                                            CONST 3 ; stack_depth = 4
                                            SHL ; stack_depth = 3
                                            CONST 1120 ; stack_depth = 4
                                            ADD ; stack_depth = 3
                                            LOCAL_SET $-1 ; stack_depth = 2
                                            .block_80_start: ; label = @11 ; stack_depth = 2
                                                .block_81_start: ; label = @12 ; stack_depth = 2
                                                    CONST 1080 ; stack_depth = 3
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                    LOCAL_TEE $1 ; stack_depth = 3
                                                    CONST 1 ; stack_depth = 4
                                                    LOCAL_GET $2 ; stack_depth = 5
                                                    SHL ; stack_depth = 4
                                                    LOCAL_TEE $2 ; stack_depth = 4
                                                    AND ; stack_depth = 3
                                                    JIF .block_81_end ; relative depth = 0 entry depth = 2 ; stack_depth = 2
                                                    CONST 1080 ; stack_depth = 3
                                                    LOCAL_GET $1 ; stack_depth = 4
                                                    LOCAL_GET $2 ; stack_depth = 5
                                                    OR ; stack_depth = 4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 2
                                                    LOCAL_GET $-1 ; stack_depth = 3
                                                    JMP .block_80_end ; relative depth = 1 entry depth = 2 ; stack_depth = 3
                                                .block_81_end: ; label = @11 entry depth = 2 ; stack_depth = 3
                                                LOCAL_GET $-1 ; stack_depth = 4
                                                CONST 8 ; stack_depth = 5
                                                ADD ; stack_depth = 4
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                                            .block_80_end: ; label = @10 entry depth = 2 ; stack_depth = 4
                                            LOCAL_SET $2 ; stack_depth = 3
                                            LOCAL_GET $-1 ; stack_depth = 4
                                            CONST 8
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                            LOCAL_GET $6 ; stack_depth = 5
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                            LOCAL_GET $2 ; stack_depth = 4
                                            CONST 12
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                            LOCAL_GET $6 ; stack_depth = 5
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            CONST 12
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                            LOCAL_GET $-1 ; stack_depth = 5
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            CONST 8
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                            LOCAL_GET $2 ; stack_depth = 5
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                            JMP .block_60_end ; relative depth = 3 entry depth = 2 ; stack_depth = 3
                                        .block_79_end: ; label = @9 entry depth = 2 ; stack_depth = 3
                                        LOCAL_GET $6 ; stack_depth = 4
                                        .block_82_start: ; label = @10 ; stack_depth = 4
                                            CONST 31 ; stack_depth = 5
                                            LOCAL_GET $1 ; stack_depth = 6
                                            CONST 16777215 ; stack_depth = 7
                                            GT_U ; stack_depth = 6
                                            JIF .block_82_end ; relative depth = 0 entry depth = 4 ; stack_depth = 5
                                            SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 4
                                        CONST 28
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                            LOCAL_GET $1 ; stack_depth = 5
                                            CONST 8 ; stack_depth = 6
                                            SHR_U ; stack_depth = 5
                                            LOCAL_TEE $-1 ; stack_depth = 5
                                            LOCAL_GET $-1 ; stack_depth = 6
                                            CONST 1048320 ; stack_depth = 7
                                            ADD ; stack_depth = 6
                                            CONST 16 ; stack_depth = 7
                                            SHR_U ; stack_depth = 6
                                            CONST 8 ; stack_depth = 7
                                            AND ; stack_depth = 6
                                            LOCAL_TEE $-1 ; stack_depth = 6
                                            SHL ; stack_depth = 5
                                            LOCAL_TEE $2 ; stack_depth = 5
                                            LOCAL_GET $2 ; stack_depth = 6
                                            CONST 520192 ; stack_depth = 7
                                            ADD ; stack_depth = 6
                                            CONST 16 ; stack_depth = 7
                                            SHR_U ; stack_depth = 6
                                            CONST 4 ; stack_depth = 7
                                            AND ; stack_depth = 6
                                            LOCAL_TEE $2 ; stack_depth = 6
                                            SHL ; stack_depth = 5
                                            LOCAL_TEE $0 ; stack_depth = 5
                                            LOCAL_GET $0 ; stack_depth = 6
                                            CONST 245760 ; stack_depth = 7
                                            ADD ; stack_depth = 6
                                            CONST 16 ; stack_depth = 7
                                            SHR_U ; stack_depth = 6
                                            CONST 2 ; stack_depth = 7
                                            AND ; stack_depth = 6
                                            LOCAL_TEE $0 ; stack_depth = 6
                                            SHL ; stack_depth = 5
                                            CONST 15 ; stack_depth = 6
                                            SHR_U ; stack_depth = 5
                                            LOCAL_GET $-1 ; stack_depth = 6
                                            LOCAL_GET $2 ; stack_depth = 7
                                            OR ; stack_depth = 6
                                            LOCAL_GET $0 ; stack_depth = 7
                                            OR ; stack_depth = 6
                                            SUB ; stack_depth = 5
                                            LOCAL_TEE $-1 ; stack_depth = 5
                                            CONST 1 ; stack_depth = 6
                                            SHL ; stack_depth = 5
                                            LOCAL_GET $1 ; stack_depth = 6
                                            LOCAL_GET $-1 ; stack_depth = 7
                                            CONST 21 ; stack_depth = 8
                                            ADD ; stack_depth = 7
                                            SHR_U ; stack_depth = 6
                                            CONST 1 ; stack_depth = 7
                                            AND ; stack_depth = 6
                                            OR ; stack_depth = 5
                                            CONST 28 ; stack_depth = 6
                                            ADD ; stack_depth = 5
                                        .block_82_end: ; label = @9 entry depth = 4 ; stack_depth = 5
                                        LOCAL_TEE $-1 ; stack_depth = 5
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 } ; stack_depth = 3
                                        LOCAL_GET $6 ; stack_depth = 4
                                        CONST 16
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                        CONST 0 ; stack_depth = 5
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 3
                                        LOCAL_GET $6 ; stack_depth = 4
                                        CONST 20
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                        CONST 0 ; stack_depth = 5
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 } ; stack_depth = 3
                                        LOCAL_GET $-1 ; stack_depth = 4
                                        CONST 2 ; stack_depth = 5
                                        SHL ; stack_depth = 4
                                        CONST 1384 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOCAL_SET $2 ; stack_depth = 3
                                        .block_83_start: ; label = @10 ; stack_depth = 3
                                            .block_84_start: ; label = @11 ; stack_depth = 3
                                                CONST 1084 ; stack_depth = 4
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                                LOCAL_TEE $0 ; stack_depth = 4
                                                CONST 1 ; stack_depth = 5
                                                LOCAL_GET $-1 ; stack_depth = 6
                                                SHL ; stack_depth = 5
                                                LOCAL_TEE $3 ; stack_depth = 5
                                                AND ; stack_depth = 4
                                                JIF .block_84_end ; relative depth = 0 entry depth = 3 ; stack_depth = 3
                                                CONST 1084 ; stack_depth = 4
                                                LOCAL_GET $0 ; stack_depth = 5
                                                LOCAL_GET $3 ; stack_depth = 6
                                                OR ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_GET $2 ; stack_depth = 4
                                                LOCAL_GET $6 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_GET $6 ; stack_depth = 4
                                                CONST 24
                                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                                LOCAL_GET $2 ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 3
                                                JMP .block_83_end ; relative depth = 1 entry depth = 3 ; stack_depth = 3
                                            .block_84_end: ; label = @10 entry depth = 3 ; stack_depth = 3
                                            LOCAL_GET $1 ; stack_depth = 4
                                            CONST 25 ; stack_depth = 5
                                            LOCAL_GET $-1 ; stack_depth = 6
                                            CONST 1 ; stack_depth = 7
                                            SHR_U ; stack_depth = 6
                                            SUB ; stack_depth = 5
                                            CONST 0 ; stack_depth = 6
                                            LOCAL_GET $-1 ; stack_depth = 7
                                            CONST 31 ; stack_depth = 8
                                            NE ; stack_depth = 7
                                            CALL @select ; stack_depth = 7
                                            SEEK_SP -2 ; Adjust stack after select ; stack_depth = 5
                                            SHL ; stack_depth = 4
                                            LOCAL_SET $-1 ; stack_depth = 3
                                            LOCAL_GET $2 ; stack_depth = 4
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                            LOCAL_SET $0 ; stack_depth = 3
                                            .loop_11_start: ; label = @11 ; stack_depth = 3
                                                LOCAL_GET $0 ; stack_depth = 4
                                                LOCAL_TEE $2 ; stack_depth = 4
                                                CONST 4 ; stack_depth = 5
                                                ADD ; stack_depth = 4
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                                                CONST -8 ; stack_depth = 5
                                                AND ; stack_depth = 4
                                                LOCAL_GET $1 ; stack_depth = 5
                                                EQ ; stack_depth = 4
                                                JIF .block_61_end ; relative depth = 3 entry depth = 2 ; stack_depth = 3
                                                LOCAL_GET $-1 ; stack_depth = 4
                                                CONST 29 ; stack_depth = 5
                                                SHR_U ; stack_depth = 4
                                                LOCAL_SET $0 ; stack_depth = 3
                                                LOCAL_GET $-1 ; stack_depth = 4
                                                CONST 1 ; stack_depth = 5
                                                SHL ; stack_depth = 4
                                                LOCAL_SET $-1 ; stack_depth = 3
                                                LOCAL_GET $2 ; stack_depth = 4
                                                LOCAL_GET $0 ; stack_depth = 5
                                                CONST 4 ; stack_depth = 6
                                                AND ; stack_depth = 5
                                                ADD ; stack_depth = 4
                                                CONST 16 ; stack_depth = 5
                                                ADD ; stack_depth = 4
                                                LOCAL_TEE $3 ; stack_depth = 4
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                                LOCAL_TEE $0 ; stack_depth = 4
                                                JIF .loop_11_start ; relative depth = 0 entry depth = 3 ; stack_depth = 3
                                            .loop_11_end: ; label = @10 entry depth = 3 ; stack_depth = 3
                                            LOCAL_GET $3 ; stack_depth = 4
                                            LOCAL_GET $6 ; stack_depth = 5
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                            LOCAL_GET $6 ; stack_depth = 4
                                            CONST 24
                                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                            LOCAL_GET $2 ; stack_depth = 5
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 3
                                        .block_83_end: ; label = @9 entry depth = 3 ; stack_depth = 3
                                        LOCAL_GET $6 ; stack_depth = 4
                                        CONST 12
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                        LOCAL_GET $6 ; stack_depth = 5
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 3
                                        LOCAL_GET $6 ; stack_depth = 4
                                        CONST 8
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                        LOCAL_GET $6 ; stack_depth = 5
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                        JMP .block_60_end ; relative depth = 2 entry depth = 2 ; stack_depth = 3
                                    .block_62_end: ; label = @8 entry depth = 2 ; stack_depth = 3
                                    CONST 1104 ; stack_depth = 4
                                    LOCAL_GET $0 ; stack_depth = 5
                                    CONST -8 ; stack_depth = 6
                                    LOCAL_GET $0 ; stack_depth = 7
                                    SUB ; stack_depth = 6
                                    CONST 7 ; stack_depth = 7
                                    AND ; stack_depth = 6
                                    CONST 0 ; stack_depth = 7
                                    LOCAL_GET $0 ; stack_depth = 8
                                    CONST 8 ; stack_depth = 9
                                    ADD ; stack_depth = 8
                                    CONST 7 ; stack_depth = 9
                                    AND ; stack_depth = 8
                                    CALL @select ; stack_depth = 8
                                    SEEK_SP -2 ; Adjust stack after select ; stack_depth = 6
                                    LOCAL_TEE $-1 ; stack_depth = 6
                                    ADD ; stack_depth = 5
                                    LOCAL_TEE $5 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    CONST 1092 ; stack_depth = 4
                                    LOCAL_GET $4 ; stack_depth = 5
                                    LOCAL_GET $-1 ; stack_depth = 6
                                    SUB ; stack_depth = 5
                                    CONST 40 ; stack_depth = 6
                                    SUB ; stack_depth = 5
                                    LOCAL_TEE $-1 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $5 ; stack_depth = 4
                                    CONST 4
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    LOCAL_GET $-1 ; stack_depth = 5
                                    CONST 1 ; stack_depth = 6
                                    OR ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    CONST 36 ; stack_depth = 5
                                    SUB ; stack_depth = 4
                                    CONST 40 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    CONST 1108 ; stack_depth = 4
                                    CONST 1568 ; stack_depth = 5
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $2 ; stack_depth = 4
                                    LOCAL_GET $1 ; stack_depth = 5
                                    CONST 39 ; stack_depth = 6
                                    LOCAL_GET $1 ; stack_depth = 7
                                    SUB ; stack_depth = 6
                                    CONST 7 ; stack_depth = 7
                                    AND ; stack_depth = 6
                                    CONST 0 ; stack_depth = 7
                                    LOCAL_GET $1 ; stack_depth = 8
                                    CONST 39 ; stack_depth = 9
                                    SUB ; stack_depth = 8
                                    CONST 7 ; stack_depth = 9
                                    AND ; stack_depth = 8
                                    CALL @select ; stack_depth = 8
                                    SEEK_SP -2 ; Adjust stack after select ; stack_depth = 6
                                    ADD ; stack_depth = 5
                                    CONST 47 ; stack_depth = 6
                                    SUB ; stack_depth = 5
                                    LOCAL_TEE $-1 ; stack_depth = 5
                                    LOCAL_GET $-1 ; stack_depth = 6
                                    LOCAL_GET $2 ; stack_depth = 7
                                    CONST 16 ; stack_depth = 8
                                    ADD ; stack_depth = 7
                                    LT_U ; stack_depth = 6
                                    CALL @select ; stack_depth = 6
                                    SEEK_SP -2 ; Adjust stack after select ; stack_depth = 4
                                    LOCAL_TEE $3 ; stack_depth = 4
                                    CONST 4
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    CONST 27 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                    CONST 1536 ; stack_depth = 4
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                    LOCAL_SET $5 ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    CONST 16 ; stack_depth = 5
                                    ADD ; stack_depth = 4
                                    LOCAL_TEE $8 ; stack_depth = 4
                                    CONST 1540 ; stack_depth = 5
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                    LOCAL_SET $-1 ; stack_depth = 4
                                    LOCAL_GET $5 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $8 ; stack_depth = 4
                                    CONST 4
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    LOCAL_GET $-1 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                    CONST 1528 ; stack_depth = 4
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                    LOCAL_SET $-1 ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    CONST 1532 ; stack_depth = 5
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                    LOCAL_SET $8 ; stack_depth = 4
                                    CONST 8
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    LOCAL_GET $-1 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    CONST 12
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    LOCAL_GET $8 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 3
                                    CONST 1536 ; stack_depth = 4
                                    LOCAL_GET $3 ; stack_depth = 5
                                    CONST 8 ; stack_depth = 6
                                    ADD ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    CONST 1532 ; stack_depth = 4
                                    LOCAL_GET $4 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    CONST 1528 ; stack_depth = 4
                                    LOCAL_GET $0 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    CONST 1540 ; stack_depth = 4
                                    CONST 0 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    CONST 24 ; stack_depth = 5
                                    ADD ; stack_depth = 4
                                    LOCAL_SET $-1 ; stack_depth = 3
                                    .loop_12_start: ; label = @9 ; stack_depth = 3
                                        LOCAL_GET $-1 ; stack_depth = 4
                                        CONST 4
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                        CONST 7 ; stack_depth = 5
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                        LOCAL_GET $-1 ; stack_depth = 4
                                        CONST 8 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOCAL_SET $0 ; stack_depth = 3
                                        LOCAL_GET $-1 ; stack_depth = 4
                                        CONST 4 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOCAL_SET $-1 ; stack_depth = 3
                                        LOCAL_GET $0 ; stack_depth = 4
                                        LOCAL_GET $1 ; stack_depth = 5
                                        LT_U ; stack_depth = 4
                                        JIF .loop_12_start ; relative depth = 0 entry depth = 3 ; stack_depth = 3
                                    .loop_12_end: ; label = @8 entry depth = 3 ; stack_depth = 3
                                    LOCAL_GET $2 ; stack_depth = 4
                                    LOCAL_GET $3 ; stack_depth = 5
                                    EQ ; stack_depth = 4
                                    JIF .block_52_end ; relative depth = 3 entry depth = 2 ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    CONST 4
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    LOCAL_GET $3 ; stack_depth = 5
                                    CONST 4 ; stack_depth = 6
                                    ADD ; stack_depth = 5
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
                                    CONST -2 ; stack_depth = 6
                                    AND ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $2 ; stack_depth = 4
                                    CONST 4
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 5
                                    LOCAL_GET $3 ; stack_depth = 5
                                    LOCAL_GET $2 ; stack_depth = 6
                                    SUB ; stack_depth = 5
                                    LOCAL_TEE $4 ; stack_depth = 5
                                    CONST 1 ; stack_depth = 6
                                    OR ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 3
                                    LOCAL_GET $3 ; stack_depth = 4
                                    LOCAL_GET $4 ; stack_depth = 5
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                    .block_85_start: ; label = @9 ; stack_depth = 3
                                        LOCAL_GET $4 ; stack_depth = 4
                                        CONST 255 ; stack_depth = 5
                                        GT_U ; stack_depth = 4
                                        JIF .block_85_end ; relative depth = 0 entry depth = 3 ; stack_depth = 3
                                        LOCAL_GET $4 ; stack_depth = 4
                                        CONST 3 ; stack_depth = 5
                                        SHR_U ; stack_depth = 4
                                        LOCAL_TEE $1 ; stack_depth = 4
                                        CONST 3 ; stack_depth = 5
                                        SHL ; stack_depth = 4
                                        CONST 1120 ; stack_depth = 5
                                        ADD ; stack_depth = 4
                                        LOCAL_SET $-1 ; stack_depth = 3
                                        .block_86_start: ; label = @10 ; stack_depth = 3
                                            .block_87_start: ; label = @11 ; stack_depth = 3
                                                CONST 1080 ; stack_depth = 4
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                                LOCAL_TEE $0 ; stack_depth = 4
                                                CONST 1 ; stack_depth = 5
                                                LOCAL_GET $1 ; stack_depth = 6
                                                SHL ; stack_depth = 5
                                                LOCAL_TEE $1 ; stack_depth = 5
                                                AND ; stack_depth = 4
                                                JIF .block_87_end ; relative depth = 0 entry depth = 3 ; stack_depth = 3
                                                CONST 1080 ; stack_depth = 4
                                                LOCAL_GET $0 ; stack_depth = 5
                                                LOCAL_GET $1 ; stack_depth = 6
                                                OR ; stack_depth = 5
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 3
                                                LOCAL_GET $-1 ; stack_depth = 4
                                                JMP .block_86_end ; relative depth = 1 entry depth = 3 ; stack_depth = 4
                                            .block_87_end: ; label = @10 entry depth = 3 ; stack_depth = 4
                                            LOCAL_GET $-1 ; stack_depth = 5
                                            CONST 8 ; stack_depth = 6
                                            ADD ; stack_depth = 5
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                                        .block_86_end: ; label = @9 entry depth = 3 ; stack_depth = 5
                                        LOCAL_SET $1 ; stack_depth = 4
                                        LOCAL_GET $-1 ; stack_depth = 5
                                        CONST 8
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                        LOCAL_GET $2 ; stack_depth = 6
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                                        LOCAL_GET $1 ; stack_depth = 5
                                        CONST 12
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                        LOCAL_GET $2 ; stack_depth = 6
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                                        LOCAL_GET $2 ; stack_depth = 5
                                        CONST 12
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                        LOCAL_GET $-1 ; stack_depth = 6
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                                        LOCAL_GET $2 ; stack_depth = 5
                                        CONST 8
                                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                        LOCAL_GET $1 ; stack_depth = 6
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                                        JMP .block_52_end ; relative depth = 4 entry depth = 2 ; stack_depth = 4
                                    .block_85_end: ; label = @8 entry depth = 3 ; stack_depth = 4
                                    LOCAL_GET $2 ; stack_depth = 5
                                    CONST 16
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                    CONST 0 ; stack_depth = 6
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 4
                                    LOCAL_GET $2 ; stack_depth = 5
                                    CONST 20
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                    CONST 0 ; stack_depth = 6
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 } ; stack_depth = 4
                                    LOCAL_GET $2 ; stack_depth = 5
                                    CONST 28 ; stack_depth = 6
                                    ADD ; stack_depth = 5
                                    .block_88_start: ; label = @9 ; stack_depth = 5
                                        CONST 31 ; stack_depth = 6
                                        LOCAL_GET $4 ; stack_depth = 7
                                        CONST 16777215 ; stack_depth = 8
                                        GT_U ; stack_depth = 7
                                        JIF .block_88_end ; relative depth = 0 entry depth = 5 ; stack_depth = 6
                                        SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 5
                                        LOCAL_GET $4 ; stack_depth = 6
                                        CONST 8 ; stack_depth = 7
                                        SHR_U ; stack_depth = 6
                                        LOCAL_TEE $-1 ; stack_depth = 6
                                        LOCAL_GET $-1 ; stack_depth = 7
                                        CONST 1048320 ; stack_depth = 8
                                        ADD ; stack_depth = 7
                                        CONST 16 ; stack_depth = 8
                                        SHR_U ; stack_depth = 7
                                        CONST 8 ; stack_depth = 8
                                        AND ; stack_depth = 7
                                        LOCAL_TEE $-1 ; stack_depth = 7
                                        SHL ; stack_depth = 6
                                        LOCAL_TEE $1 ; stack_depth = 6
                                        LOCAL_GET $1 ; stack_depth = 7
                                        CONST 520192 ; stack_depth = 8
                                        ADD ; stack_depth = 7
                                        CONST 16 ; stack_depth = 8
                                        SHR_U ; stack_depth = 7
                                        CONST 4 ; stack_depth = 8
                                        AND ; stack_depth = 7
                                        LOCAL_TEE $1 ; stack_depth = 7
                                        SHL ; stack_depth = 6
                                        LOCAL_TEE $0 ; stack_depth = 6
                                        LOCAL_GET $0 ; stack_depth = 7
                                        CONST 245760 ; stack_depth = 8
                                        ADD ; stack_depth = 7
                                        CONST 16 ; stack_depth = 8
                                        SHR_U ; stack_depth = 7
                                        CONST 2 ; stack_depth = 8
                                        AND ; stack_depth = 7
                                        LOCAL_TEE $0 ; stack_depth = 7
                                        SHL ; stack_depth = 6
                                        CONST 15 ; stack_depth = 7
                                        SHR_U ; stack_depth = 6
                                        LOCAL_GET $-1 ; stack_depth = 7
                                        LOCAL_GET $1 ; stack_depth = 8
                                        OR ; stack_depth = 7
                                        LOCAL_GET $0 ; stack_depth = 8
                                        OR ; stack_depth = 7
                                        SUB ; stack_depth = 6
                                        LOCAL_TEE $-1 ; stack_depth = 6
                                        CONST 1 ; stack_depth = 7
                                        SHL ; stack_depth = 6
                                        LOCAL_GET $4 ; stack_depth = 7
                                        LOCAL_GET $-1 ; stack_depth = 8
                                        CONST 21 ; stack_depth = 9
                                        ADD ; stack_depth = 8
                                        SHR_U ; stack_depth = 7
                                        CONST 1 ; stack_depth = 8
                                        AND ; stack_depth = 7
                                        OR ; stack_depth = 6
                                        CONST 28 ; stack_depth = 7
                                        ADD ; stack_depth = 6
                                    .block_88_end: ; label = @8 entry depth = 5 ; stack_depth = 6
                                    LOCAL_TEE $-1 ; stack_depth = 6
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                    LOCAL_GET $-1 ; stack_depth = 5
                                    CONST 2 ; stack_depth = 6
                                    SHL ; stack_depth = 5
                                    CONST 1384 ; stack_depth = 6
                                    ADD ; stack_depth = 5
                                    LOCAL_SET $1 ; stack_depth = 4
                                    .block_89_start: ; label = @9 ; stack_depth = 4
                                        .block_90_start: ; label = @10 ; stack_depth = 4
                                            CONST 1084 ; stack_depth = 5
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                            LOCAL_TEE $0 ; stack_depth = 5
                                            CONST 1 ; stack_depth = 6
                                            LOCAL_GET $-1 ; stack_depth = 7
                                            SHL ; stack_depth = 6
                                            LOCAL_TEE $3 ; stack_depth = 6
                                            AND ; stack_depth = 5
                                            JIF .block_90_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                                            CONST 1084 ; stack_depth = 5
                                            LOCAL_GET $0 ; stack_depth = 6
                                            LOCAL_GET $3 ; stack_depth = 7
                                            OR ; stack_depth = 6
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                            LOCAL_GET $1 ; stack_depth = 5
                                            LOCAL_GET $2 ; stack_depth = 6
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                            LOCAL_GET $2 ; stack_depth = 5
                                            CONST 24 ; stack_depth = 6
                                            ADD ; stack_depth = 5
                                            LOCAL_GET $1 ; stack_depth = 6
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                            JMP .block_89_end ; relative depth = 1 entry depth = 4 ; stack_depth = 4
                                        .block_90_end: ; label = @9 entry depth = 4 ; stack_depth = 4
                                        LOCAL_GET $4 ; stack_depth = 5
                                        CONST 25 ; stack_depth = 6
                                        LOCAL_GET $-1 ; stack_depth = 7
                                        CONST 1 ; stack_depth = 8
                                        SHR_U ; stack_depth = 7
                                        SUB ; stack_depth = 6
                                        CONST 0 ; stack_depth = 7
                                        LOCAL_GET $-1 ; stack_depth = 8
                                        CONST 31 ; stack_depth = 9
                                        NE ; stack_depth = 8
                                        CALL @select ; stack_depth = 8
                                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 6
                                        SHL ; stack_depth = 5
                                        LOCAL_SET $-1 ; stack_depth = 4
                                        LOCAL_GET $1 ; stack_depth = 5
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                        LOCAL_SET $0 ; stack_depth = 4
                                        .loop_13_start: ; label = @10 ; stack_depth = 4
                                            LOCAL_GET $0 ; stack_depth = 5
                                            LOCAL_TEE $1 ; stack_depth = 5
                                            CONST 4 ; stack_depth = 6
                                            ADD ; stack_depth = 5
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
                                            CONST -8 ; stack_depth = 6
                                            AND ; stack_depth = 5
                                            LOCAL_GET $4 ; stack_depth = 6
                                            EQ ; stack_depth = 5
                                            JIF .block_59_end ; relative depth = 4 entry depth = 2 ; stack_depth = 4
                                            LOCAL_GET $-1 ; stack_depth = 5
                                            CONST 29 ; stack_depth = 6
                                            SHR_U ; stack_depth = 5
                                            LOCAL_SET $0 ; stack_depth = 4
                                            LOCAL_GET $-1 ; stack_depth = 5
                                            CONST 1 ; stack_depth = 6
                                            SHL ; stack_depth = 5
                                            LOCAL_SET $-1 ; stack_depth = 4
                                            LOCAL_GET $1 ; stack_depth = 5
                                            LOCAL_GET $0 ; stack_depth = 6
                                            CONST 4 ; stack_depth = 7
                                            AND ; stack_depth = 6
                                            ADD ; stack_depth = 5
                                            CONST 16 ; stack_depth = 6
                                            ADD ; stack_depth = 5
                                            LOCAL_TEE $3 ; stack_depth = 5
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                                            LOCAL_TEE $0 ; stack_depth = 5
                                            JIF .loop_13_start ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                                        .loop_13_end: ; label = @9 entry depth = 4 ; stack_depth = 4
                                        LOCAL_GET $3 ; stack_depth = 5
                                        LOCAL_GET $2 ; stack_depth = 6
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                        LOCAL_GET $2 ; stack_depth = 5
                                        CONST 24 ; stack_depth = 6
                                        ADD ; stack_depth = 5
                                        LOCAL_GET $1 ; stack_depth = 6
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                                    .block_89_end: ; label = @8 entry depth = 4 ; stack_depth = 4
                                    LOCAL_GET $2 ; stack_depth = 5
                                    CONST 12
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                    LOCAL_GET $2 ; stack_depth = 6
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                                    LOCAL_GET $2 ; stack_depth = 5
                                    CONST 8
                                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                    LOCAL_GET $2 ; stack_depth = 6
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                                    JMP .block_52_end ; relative depth = 3 entry depth = 2 ; stack_depth = 4
                                .block_61_end: ; label = @7 entry depth = 2 ; stack_depth = 4
                                LOCAL_GET $2 ; stack_depth = 5
                                CONST 8 ; stack_depth = 6
                                ADD ; stack_depth = 5
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                                LOCAL_TEE $-1 ; stack_depth = 5
                                CONST 12
                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                LOCAL_GET $6 ; stack_depth = 6
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                                LOCAL_GET $2 ; stack_depth = 5
                                CONST 8
                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                LOCAL_GET $6 ; stack_depth = 6
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                                LOCAL_GET $6 ; stack_depth = 5
                                CONST 24
                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                CONST 0 ; stack_depth = 6
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 4
                                LOCAL_GET $6 ; stack_depth = 5
                                CONST 12
                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                LOCAL_GET $2 ; stack_depth = 6
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                                LOCAL_GET $6 ; stack_depth = 5
                                CONST 8
                                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                                LOCAL_GET $-1 ; stack_depth = 6
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                            .block_60_end: ; label = @6 entry depth = 2 ; stack_depth = 4
                            LOCAL_GET $4 ; stack_depth = 5
                            CONST 8 ; stack_depth = 6
                            ADD ; stack_depth = 5
                            LOCAL_SET $-1 ; stack_depth = 4
                            JMP .block_0_end ; relative depth = 5 entry depth = 0 ; stack_depth = 4
                        .block_59_end: ; label = @5 entry depth = 2 ; stack_depth = 4
                        LOCAL_GET $1 ; stack_depth = 5
                        CONST 8 ; stack_depth = 6
                        ADD ; stack_depth = 5
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                        LOCAL_TEE $-1 ; stack_depth = 5
                        CONST 12
                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                        LOCAL_GET $2 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                        LOCAL_GET $1 ; stack_depth = 5
                        CONST 8
                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                        LOCAL_GET $2 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                        LOCAL_GET $2 ; stack_depth = 5
                        CONST 24 ; stack_depth = 6
                        ADD ; stack_depth = 5
                        CONST 0 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                        LOCAL_GET $2 ; stack_depth = 5
                        CONST 12
                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                        LOCAL_GET $1 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 4
                        LOCAL_GET $2 ; stack_depth = 5
                        CONST 8
                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                        LOCAL_GET $-1 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 4
                    .block_52_end: ; label = @4 entry depth = 2 ; stack_depth = 4
                    CONST 1092 ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                    LOCAL_TEE $-1 ; stack_depth = 5
                    LOCAL_GET $6 ; stack_depth = 6
                    LE_U ; stack_depth = 5
                    JIF .block_3_end ; relative depth = 0 entry depth = 0 ; stack_depth = 4
                    CONST 1092 ; stack_depth = 5
                    LOCAL_GET $-1 ; stack_depth = 6
                    LOCAL_GET $6 ; stack_depth = 7
                    SUB ; stack_depth = 6
                    LOCAL_TEE $2 ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                    CONST 1104 ; stack_depth = 5
                    CONST 1104 ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
                    LOCAL_TEE $-1 ; stack_depth = 6
                    LOCAL_GET $6 ; stack_depth = 7
                    ADD ; stack_depth = 6
                    LOCAL_TEE $1 ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $1 ; stack_depth = 5
                    CONST 4
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                    LOCAL_GET $2 ; stack_depth = 6
                    CONST 1 ; stack_depth = 7
                    OR ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $-1 ; stack_depth = 5
                    CONST 4
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                    LOCAL_GET $6 ; stack_depth = 6
                    CONST 3 ; stack_depth = 7
                    OR ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $-1 ; stack_depth = 5
                    CONST 8 ; stack_depth = 6
                    ADD ; stack_depth = 5
                    LOCAL_SET $-1 ; stack_depth = 4
                    JMP .block_0_end ; relative depth = 3 entry depth = 0 ; stack_depth = 4
                .block_3_end: ; label = @3 entry depth = 0 ; stack_depth = 4
                CALL @func_5 ; stack_depth = 4
                SEEK_SP 1 ; Adjust stack after call (args: 0, rets: 1) ; stack_depth = 5
                CONST 48 ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                CONST 0 ; stack_depth = 5
                LOCAL_SET $-1 ; stack_depth = 4
                JMP .block_0_end ; relative depth = 2 entry depth = 0 ; stack_depth = 4
            .block_2_end: ; label = @2 entry depth = 0 ; stack_depth = 4
            .block_91_start: ; label = @3 ; stack_depth = 4
                LOCAL_GET $5 ; stack_depth = 5
                CONST 0 ; stack_depth = 6
                EQ ; stack_depth = 5
                JIF .block_91_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                .block_92_start: ; label = @4 ; stack_depth = 4
                    .block_93_start: ; label = @5 ; stack_depth = 4
                        LOCAL_GET $3 ; stack_depth = 5
                        LOCAL_GET $3 ; stack_depth = 6
                        CONST 28 ; stack_depth = 7
                        ADD ; stack_depth = 6
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 } ; stack_depth = 6
                        LOCAL_TEE $1 ; stack_depth = 6
                        CONST 2 ; stack_depth = 7
                        SHL ; stack_depth = 6
                        CONST 1384 ; stack_depth = 7
                        ADD ; stack_depth = 6
                        LOCAL_TEE $-1 ; stack_depth = 6
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
                        NE ; stack_depth = 5
                        JIF .block_93_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                        LOCAL_GET $-1 ; stack_depth = 5
                        LOCAL_GET $0 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                        LOCAL_GET $0 ; stack_depth = 5
                        JIF .block_92_end ; relative depth = 1 entry depth = 4 ; stack_depth = 4
                        CONST 1084 ; stack_depth = 5
                        CONST -2 ; stack_depth = 6
                        LOCAL_GET $1 ; stack_depth = 7
                        CALL @func_22 ; stack_depth = 7
                        SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1) ; stack_depth = 6
                        LOCAL_GET $8 ; stack_depth = 7
                        AND ; stack_depth = 6
                        LOCAL_TEE $8 ; stack_depth = 6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                        JMP .block_91_end ; relative depth = 2 entry depth = 4 ; stack_depth = 4
                    .block_93_end: ; label = @4 entry depth = 4 ; stack_depth = 4
                    LOCAL_GET $5 ; stack_depth = 5
                    CONST 16 ; stack_depth = 6
                    CONST 20 ; stack_depth = 7
                    LOCAL_GET $5 ; stack_depth = 8
                    CONST 16 ; stack_depth = 9
                    ADD ; stack_depth = 8
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 8
                    LOCAL_GET $3 ; stack_depth = 9
                    EQ ; stack_depth = 8
                    CALL @select ; stack_depth = 8
                    SEEK_SP -2 ; Adjust stack after select ; stack_depth = 6
                    ADD ; stack_depth = 5
                    LOCAL_GET $0 ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $0 ; stack_depth = 5
                    CONST 0 ; stack_depth = 6
                    EQ ; stack_depth = 5
                    JIF .block_91_end ; relative depth = 1 entry depth = 4 ; stack_depth = 4
                .block_92_end: ; label = @3 entry depth = 4 ; stack_depth = 4
                LOCAL_GET $0 ; stack_depth = 5
                CONST 24
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                LOCAL_GET $5 ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 4
                .block_94_start: ; label = @4 ; stack_depth = 4
                    LOCAL_GET $3 ; stack_depth = 5
                    CONST 16 ; stack_depth = 6
                    ADD ; stack_depth = 5
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 5
                    LOCAL_TEE $-1 ; stack_depth = 5
                    CONST 0 ; stack_depth = 6
                    EQ ; stack_depth = 5
                    JIF .block_94_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                    LOCAL_GET $0 ; stack_depth = 5
                    CONST 16
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                    LOCAL_GET $-1 ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $-1 ; stack_depth = 5
                    CONST 24
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                    LOCAL_GET $0 ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 4
                .block_94_end: ; label = @3 entry depth = 4 ; stack_depth = 4
                LOCAL_GET $3 ; stack_depth = 5
                CONST 20 ; stack_depth = 6
                ADD ; stack_depth = 5
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                LOCAL_TEE $-1 ; stack_depth = 5
                CONST 0 ; stack_depth = 6
                EQ ; stack_depth = 5
                JIF .block_91_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                LOCAL_GET $0 ; stack_depth = 5
                CONST 20 ; stack_depth = 6
                ADD ; stack_depth = 5
                LOCAL_GET $-1 ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                LOCAL_GET $-1 ; stack_depth = 5
                CONST 24
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                LOCAL_GET $0 ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 4
            .block_91_end: ; label = @2 entry depth = 4 ; stack_depth = 4
            .block_95_start: ; label = @3 ; stack_depth = 4
                .block_96_start: ; label = @4 ; stack_depth = 4
                    LOCAL_GET $2 ; stack_depth = 5
                    CONST 15 ; stack_depth = 6
                    GT_U ; stack_depth = 5
                    JIF .block_96_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                    LOCAL_GET $3 ; stack_depth = 5
                    CONST 4
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                    LOCAL_GET $2 ; stack_depth = 6
                    LOCAL_GET $6 ; stack_depth = 7
                    ADD ; stack_depth = 6
                    LOCAL_TEE $-1 ; stack_depth = 6
                    CONST 3 ; stack_depth = 7
                    OR ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                    LOCAL_GET $-1 ; stack_depth = 5
                    LOCAL_GET $3 ; stack_depth = 6
                    ADD ; stack_depth = 5
                    CONST 4 ; stack_depth = 6
                    ADD ; stack_depth = 5
                    LOCAL_TEE $-1 ; stack_depth = 5
                    LOCAL_GET $-1 ; stack_depth = 6
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
                    CONST 1 ; stack_depth = 7
                    OR ; stack_depth = 6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                    JMP .block_95_end ; relative depth = 1 entry depth = 4 ; stack_depth = 4
                .block_96_end: ; label = @3 entry depth = 4 ; stack_depth = 4
                LOCAL_GET $3 ; stack_depth = 5
                CONST 4
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                LOCAL_GET $6 ; stack_depth = 6
                CONST 3 ; stack_depth = 7
                OR ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                LOCAL_GET $3 ; stack_depth = 5
                LOCAL_GET $6 ; stack_depth = 6
                ADD ; stack_depth = 5
                LOCAL_TEE $0 ; stack_depth = 5
                CONST 4
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 6
                LOCAL_GET $2 ; stack_depth = 6
                CONST 1 ; stack_depth = 7
                OR ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 4
                LOCAL_GET $0 ; stack_depth = 5
                LOCAL_GET $2 ; stack_depth = 6
                ADD ; stack_depth = 5
                LOCAL_GET $2 ; stack_depth = 6
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                .block_97_start: ; label = @4 ; stack_depth = 4
                    LOCAL_GET $2 ; stack_depth = 5
                    CONST 255 ; stack_depth = 6
                    GT_U ; stack_depth = 5
                    JIF .block_97_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                    LOCAL_GET $2 ; stack_depth = 5
                    CONST 3 ; stack_depth = 6
                    SHR_U ; stack_depth = 5
                    LOCAL_TEE $2 ; stack_depth = 5
                    CONST 3 ; stack_depth = 6
                    SHL ; stack_depth = 5
                    CONST 1120 ; stack_depth = 6
                    ADD ; stack_depth = 5
                    LOCAL_SET $-1 ; stack_depth = 4
                    .block_98_start: ; label = @5 ; stack_depth = 4
                        .block_99_start: ; label = @6 ; stack_depth = 4
                            CONST 1080 ; stack_depth = 5
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                            LOCAL_TEE $1 ; stack_depth = 5
                            CONST 1 ; stack_depth = 6
                            LOCAL_GET $2 ; stack_depth = 7
                            SHL ; stack_depth = 6
                            LOCAL_TEE $2 ; stack_depth = 6
                            AND ; stack_depth = 5
                            JIF .block_99_end ; relative depth = 0 entry depth = 4 ; stack_depth = 4
                            CONST 1080 ; stack_depth = 5
                            LOCAL_GET $1 ; stack_depth = 6
                            LOCAL_GET $2 ; stack_depth = 7
                            OR ; stack_depth = 6
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 4
                            LOCAL_GET $-1 ; stack_depth = 5
                            JMP .block_98_end ; relative depth = 1 entry depth = 4 ; stack_depth = 5
                        .block_99_end: ; label = @5 entry depth = 4 ; stack_depth = 5
                        LOCAL_GET $-1 ; stack_depth = 6
                        CONST 8 ; stack_depth = 7
                        ADD ; stack_depth = 6
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 6
                    .block_98_end: ; label = @4 entry depth = 4 ; stack_depth = 6
                    LOCAL_SET $2 ; stack_depth = 5
                    LOCAL_GET $-1 ; stack_depth = 6
                    CONST 8
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $0 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                    LOCAL_GET $2 ; stack_depth = 6
                    CONST 12
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $0 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 5
                    LOCAL_GET $0 ; stack_depth = 6
                    CONST 12
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $-1 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 5
                    LOCAL_GET $0 ; stack_depth = 6
                    CONST 8
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $2 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                    JMP .block_95_end ; relative depth = 1 entry depth = 4 ; stack_depth = 5
                .block_97_end: ; label = @3 entry depth = 4 ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                .block_100_start: ; label = @4 ; stack_depth = 6
                    CONST 31 ; stack_depth = 7
                    LOCAL_GET $2 ; stack_depth = 8
                    CONST 16777215 ; stack_depth = 9
                    GT_U ; stack_depth = 8
                    JIF .block_100_end ; relative depth = 0 entry depth = 6 ; stack_depth = 7
                    SEEK_SP -1 ; Adjust stack after drop ; stack_depth = 6
                CONST 28
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $2 ; stack_depth = 7
                    CONST 8 ; stack_depth = 8
                    SHR_U ; stack_depth = 7
                    LOCAL_TEE $-1 ; stack_depth = 7
                    LOCAL_GET $-1 ; stack_depth = 8
                    CONST 1048320 ; stack_depth = 9
                    ADD ; stack_depth = 8
                    CONST 16 ; stack_depth = 9
                    SHR_U ; stack_depth = 8
                    CONST 8 ; stack_depth = 9
                    AND ; stack_depth = 8
                    LOCAL_TEE $-1 ; stack_depth = 8
                    SHL ; stack_depth = 7
                    LOCAL_TEE $1 ; stack_depth = 7
                    LOCAL_GET $1 ; stack_depth = 8
                    CONST 520192 ; stack_depth = 9
                    ADD ; stack_depth = 8
                    CONST 16 ; stack_depth = 9
                    SHR_U ; stack_depth = 8
                    CONST 4 ; stack_depth = 9
                    AND ; stack_depth = 8
                    LOCAL_TEE $1 ; stack_depth = 8
                    SHL ; stack_depth = 7
                    LOCAL_TEE $6 ; stack_depth = 7
                    LOCAL_GET $6 ; stack_depth = 8
                    CONST 245760 ; stack_depth = 9
                    ADD ; stack_depth = 8
                    CONST 16 ; stack_depth = 9
                    SHR_U ; stack_depth = 8
                    CONST 2 ; stack_depth = 9
                    AND ; stack_depth = 8
                    LOCAL_TEE $6 ; stack_depth = 8
                    SHL ; stack_depth = 7
                    CONST 15 ; stack_depth = 8
                    SHR_U ; stack_depth = 7
                    LOCAL_GET $-1 ; stack_depth = 8
                    LOCAL_GET $1 ; stack_depth = 9
                    OR ; stack_depth = 8
                    LOCAL_GET $6 ; stack_depth = 9
                    OR ; stack_depth = 8
                    SUB ; stack_depth = 7
                    LOCAL_TEE $-1 ; stack_depth = 7
                    CONST 1 ; stack_depth = 8
                    SHL ; stack_depth = 7
                    LOCAL_GET $2 ; stack_depth = 8
                    LOCAL_GET $-1 ; stack_depth = 9
                    CONST 21 ; stack_depth = 10
                    ADD ; stack_depth = 9
                    SHR_U ; stack_depth = 8
                    CONST 1 ; stack_depth = 9
                    AND ; stack_depth = 8
                    OR ; stack_depth = 7
                    CONST 28 ; stack_depth = 8
                    ADD ; stack_depth = 7
                .block_100_end: ; label = @3 entry depth = 6 ; stack_depth = 7
                LOCAL_TEE $-1 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 } ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 16
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                CONST 0 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 20
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                CONST 0 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 } ; stack_depth = 5
                LOCAL_GET $-1 ; stack_depth = 6
                CONST 2 ; stack_depth = 7
                SHL ; stack_depth = 6
                CONST 1384 ; stack_depth = 7
                ADD ; stack_depth = 6
                LOCAL_SET $1 ; stack_depth = 5
                .block_101_start: ; label = @4 ; stack_depth = 5
                    .block_102_start: ; label = @5 ; stack_depth = 5
                        .block_103_start: ; label = @6 ; stack_depth = 5
                            LOCAL_GET $8 ; stack_depth = 6
                            CONST 1 ; stack_depth = 7
                            LOCAL_GET $-1 ; stack_depth = 8
                            SHL ; stack_depth = 7
                            LOCAL_TEE $6 ; stack_depth = 7
                            AND ; stack_depth = 6
                            JIF .block_103_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                            CONST 1084 ; stack_depth = 6
                            LOCAL_GET $6 ; stack_depth = 7
                            LOCAL_GET $8 ; stack_depth = 8
                            OR ; stack_depth = 7
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                            LOCAL_GET $1 ; stack_depth = 6
                            LOCAL_GET $0 ; stack_depth = 7
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                            LOCAL_GET $0 ; stack_depth = 6
                            CONST 24
                            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                            LOCAL_GET $1 ; stack_depth = 7
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 5
                            JMP .block_102_end ; relative depth = 1 entry depth = 5 ; stack_depth = 5
                        .block_103_end: ; label = @5 entry depth = 5 ; stack_depth = 5
                        LOCAL_GET $2 ; stack_depth = 6
                        CONST 25 ; stack_depth = 7
                        LOCAL_GET $-1 ; stack_depth = 8
                        CONST 1 ; stack_depth = 9
                        SHR_U ; stack_depth = 8
                        SUB ; stack_depth = 7
                        CONST 0 ; stack_depth = 8
                        LOCAL_GET $-1 ; stack_depth = 9
                        CONST 31 ; stack_depth = 10
                        NE ; stack_depth = 9
                        CALL @select ; stack_depth = 9
                        SEEK_SP -2 ; Adjust stack after select ; stack_depth = 7
                        SHL ; stack_depth = 6
                        LOCAL_SET $-1 ; stack_depth = 5
                        LOCAL_GET $1 ; stack_depth = 6
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
                        LOCAL_SET $6 ; stack_depth = 5
                        .loop_14_start: ; label = @6 ; stack_depth = 5
                            LOCAL_GET $6 ; stack_depth = 6
                            LOCAL_TEE $1 ; stack_depth = 6
                            CONST 4 ; stack_depth = 7
                            ADD ; stack_depth = 6
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 6
                            CONST -8 ; stack_depth = 7
                            AND ; stack_depth = 6
                            LOCAL_GET $2 ; stack_depth = 7
                            EQ ; stack_depth = 6
                            JIF .block_101_end ; relative depth = 2 entry depth = 5 ; stack_depth = 5
                            LOCAL_GET $-1 ; stack_depth = 6
                            CONST 29 ; stack_depth = 7
                            SHR_U ; stack_depth = 6
                            LOCAL_SET $6 ; stack_depth = 5
                            LOCAL_GET $-1 ; stack_depth = 6
                            CONST 1 ; stack_depth = 7
                            SHL ; stack_depth = 6
                            LOCAL_SET $-1 ; stack_depth = 5
                            LOCAL_GET $1 ; stack_depth = 6
                            LOCAL_GET $6 ; stack_depth = 7
                            CONST 4 ; stack_depth = 8
                            AND ; stack_depth = 7
                            ADD ; stack_depth = 6
                            CONST 16 ; stack_depth = 7
                            ADD ; stack_depth = 6
                            LOCAL_TEE $4 ; stack_depth = 6
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
                            LOCAL_TEE $6 ; stack_depth = 6
                            JIF .loop_14_start ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                        .loop_14_end: ; label = @5 entry depth = 5 ; stack_depth = 5
                        LOCAL_GET $4 ; stack_depth = 6
                        LOCAL_GET $0 ; stack_depth = 7
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                        LOCAL_GET $0 ; stack_depth = 6
                        CONST 24
                        ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                        LOCAL_GET $1 ; stack_depth = 7
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 5
                    .block_102_end: ; label = @4 entry depth = 5 ; stack_depth = 5
                    LOCAL_GET $0 ; stack_depth = 6
                    CONST 12
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $0 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 5
                    LOCAL_GET $0 ; stack_depth = 6
                    CONST 8
                    ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                    LOCAL_GET $0 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                    JMP .block_95_end ; relative depth = 1 entry depth = 4 ; stack_depth = 5
                .block_101_end: ; label = @3 entry depth = 5 ; stack_depth = 5
                LOCAL_GET $1 ; stack_depth = 6
                CONST 8 ; stack_depth = 7
                ADD ; stack_depth = 6
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 6
                LOCAL_TEE $-1 ; stack_depth = 6
                CONST 12
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $0 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 5
                LOCAL_GET $1 ; stack_depth = 6
                CONST 8
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $0 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 24
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                CONST 0 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 12
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $1 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 8
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $-1 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 5
            .block_95_end: ; label = @2 entry depth = 4 ; stack_depth = 5
            LOCAL_GET $3 ; stack_depth = 6
            CONST 8 ; stack_depth = 7
            ADD ; stack_depth = 6
            LOCAL_SET $-1 ; stack_depth = 5
            JMP .block_0_end ; relative depth = 1 entry depth = 0 ; stack_depth = 5
        .block_1_end: ; label = @1 entry depth = 0 ; stack_depth = 5
        .block_104_start: ; label = @2 ; stack_depth = 5
            LOCAL_GET $10 ; stack_depth = 6
            CONST 0 ; stack_depth = 7
            EQ ; stack_depth = 6
            JIF .block_104_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
            .block_105_start: ; label = @3 ; stack_depth = 5
                .block_106_start: ; label = @4 ; stack_depth = 5
                    LOCAL_GET $0 ; stack_depth = 6
                    LOCAL_GET $0 ; stack_depth = 7
                    CONST 28 ; stack_depth = 8
                    ADD ; stack_depth = 7
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 } ; stack_depth = 7
                    LOCAL_TEE $1 ; stack_depth = 7
                    CONST 2 ; stack_depth = 8
                    SHL ; stack_depth = 7
                    CONST 1384 ; stack_depth = 8
                    ADD ; stack_depth = 7
                    LOCAL_TEE $-1 ; stack_depth = 7
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 7
                    NE ; stack_depth = 6
                    JIF .block_106_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                    LOCAL_GET $-1 ; stack_depth = 6
                    LOCAL_GET $3 ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                    LOCAL_GET $3 ; stack_depth = 6
                    JIF .block_105_end ; relative depth = 1 entry depth = 5 ; stack_depth = 5
                    CONST 1084 ; stack_depth = 6
                    CONST -2 ; stack_depth = 7
                    LOCAL_GET $1 ; stack_depth = 8
                    CALL @func_22 ; stack_depth = 8
                    SEEK_SP -1 ; Adjust stack after call (args: 2, rets: 1) ; stack_depth = 7
                    LOCAL_GET $9 ; stack_depth = 8
                    AND ; stack_depth = 7
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                    JMP .block_104_end ; relative depth = 2 entry depth = 5 ; stack_depth = 5
                .block_106_end: ; label = @3 entry depth = 5 ; stack_depth = 5
                LOCAL_GET $10 ; stack_depth = 6
                CONST 16 ; stack_depth = 7
                CONST 20 ; stack_depth = 8
                LOCAL_GET $10 ; stack_depth = 9
                CONST 16 ; stack_depth = 10
                ADD ; stack_depth = 9
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 9
                LOCAL_GET $0 ; stack_depth = 10
                EQ ; stack_depth = 9
                CALL @select ; stack_depth = 9
                SEEK_SP -2 ; Adjust stack after select ; stack_depth = 7
                ADD ; stack_depth = 6
                LOCAL_GET $3 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                LOCAL_GET $3 ; stack_depth = 6
                CONST 0 ; stack_depth = 7
                EQ ; stack_depth = 6
                JIF .block_104_end ; relative depth = 1 entry depth = 5 ; stack_depth = 5
            .block_105_end: ; label = @2 entry depth = 5 ; stack_depth = 5
            LOCAL_GET $3 ; stack_depth = 6
            CONST 24
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
            LOCAL_GET $10 ; stack_depth = 7
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 5
            .block_107_start: ; label = @3 ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 16 ; stack_depth = 7
                ADD ; stack_depth = 6
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 6
                LOCAL_TEE $-1 ; stack_depth = 6
                CONST 0 ; stack_depth = 7
                EQ ; stack_depth = 6
                JIF .block_107_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                LOCAL_GET $3 ; stack_depth = 6
                CONST 16
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $-1 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 } ; stack_depth = 5
                LOCAL_GET $-1 ; stack_depth = 6
                CONST 24
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $3 ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 5
            .block_107_end: ; label = @2 entry depth = 5 ; stack_depth = 5
            LOCAL_GET $0 ; stack_depth = 6
            CONST 20 ; stack_depth = 7
            ADD ; stack_depth = 6
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
            LOCAL_TEE $-1 ; stack_depth = 6
            CONST 0 ; stack_depth = 7
            EQ ; stack_depth = 6
            JIF .block_104_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
            LOCAL_GET $3 ; stack_depth = 6
            CONST 20 ; stack_depth = 7
            ADD ; stack_depth = 6
            LOCAL_GET $-1 ; stack_depth = 7
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
            LOCAL_GET $-1 ; stack_depth = 6
            CONST 24
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
            LOCAL_GET $3 ; stack_depth = 7
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 } ; stack_depth = 5
        .block_104_end: ; label = @1 entry depth = 5 ; stack_depth = 5
        .block_108_start: ; label = @2 ; stack_depth = 5
            .block_109_start: ; label = @3 ; stack_depth = 5
                LOCAL_GET $2 ; stack_depth = 6
                CONST 15 ; stack_depth = 7
                GT_U ; stack_depth = 6
                JIF .block_109_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                LOCAL_GET $0 ; stack_depth = 6
                CONST 4
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
                LOCAL_GET $2 ; stack_depth = 7
                LOCAL_GET $6 ; stack_depth = 8
                ADD ; stack_depth = 7
                LOCAL_TEE $-1 ; stack_depth = 7
                CONST 3 ; stack_depth = 8
                OR ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
                LOCAL_GET $-1 ; stack_depth = 6
                LOCAL_GET $0 ; stack_depth = 7
                ADD ; stack_depth = 6
                CONST 4 ; stack_depth = 7
                ADD ; stack_depth = 6
                LOCAL_TEE $-1 ; stack_depth = 6
                LOCAL_GET $-1 ; stack_depth = 7
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 7
                CONST 1 ; stack_depth = 8
                OR ; stack_depth = 7
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                JMP .block_108_end ; relative depth = 1 entry depth = 5 ; stack_depth = 5
            .block_109_end: ; label = @2 entry depth = 5 ; stack_depth = 5
            LOCAL_GET $0 ; stack_depth = 6
            CONST 4
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
            LOCAL_GET $6 ; stack_depth = 7
            CONST 3 ; stack_depth = 8
            OR ; stack_depth = 7
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
            LOCAL_GET $0 ; stack_depth = 6
            LOCAL_GET $6 ; stack_depth = 7
            ADD ; stack_depth = 6
            LOCAL_TEE $1 ; stack_depth = 6
            CONST 4
            ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 7
            LOCAL_GET $2 ; stack_depth = 7
            CONST 1 ; stack_depth = 8
            OR ; stack_depth = 7
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 } ; stack_depth = 5
            LOCAL_GET $1 ; stack_depth = 6
            LOCAL_GET $2 ; stack_depth = 7
            ADD ; stack_depth = 6
            LOCAL_GET $2 ; stack_depth = 7
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
            .block_110_start: ; label = @3 ; stack_depth = 5
                LOCAL_GET $8 ; stack_depth = 6
                CONST 0 ; stack_depth = 7
                EQ ; stack_depth = 6
                JIF .block_110_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                LOCAL_GET $8 ; stack_depth = 6
                CONST 3 ; stack_depth = 7
                SHR_U ; stack_depth = 6
                LOCAL_TEE $3 ; stack_depth = 6
                CONST 3 ; stack_depth = 7
                SHL ; stack_depth = 6
                CONST 1120 ; stack_depth = 7
                ADD ; stack_depth = 6
                LOCAL_SET $6 ; stack_depth = 5
                CONST 1100 ; stack_depth = 6
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
                LOCAL_SET $-1 ; stack_depth = 5
                .block_111_start: ; label = @4 ; stack_depth = 5
                    .block_112_start: ; label = @5 ; stack_depth = 5
                        CONST 1 ; stack_depth = 6
                        LOCAL_GET $3 ; stack_depth = 7
                        SHL ; stack_depth = 6
                        LOCAL_TEE $3 ; stack_depth = 6
                        LOCAL_GET $4 ; stack_depth = 7
                        AND ; stack_depth = 6
                        JIF .block_112_end ; relative depth = 0 entry depth = 5 ; stack_depth = 5
                        CONST 1080 ; stack_depth = 6
                        LOCAL_GET $3 ; stack_depth = 7
                        LOCAL_GET $4 ; stack_depth = 8
                        OR ; stack_depth = 7
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 5
                        LOCAL_GET $6 ; stack_depth = 6
                        JMP .block_111_end ; relative depth = 1 entry depth = 5 ; stack_depth = 6
                    .block_112_end: ; label = @4 entry depth = 5 ; stack_depth = 6
                    LOCAL_GET $6 ; stack_depth = 7
                    CONST 8 ; stack_depth = 8
                    ADD ; stack_depth = 7
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 7
                .block_111_end: ; label = @3 entry depth = 5 ; stack_depth = 7
                LOCAL_SET $3 ; stack_depth = 6
                LOCAL_GET $6 ; stack_depth = 7
                CONST 8
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 8
                LOCAL_GET $-1 ; stack_depth = 8
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 6
                LOCAL_GET $3 ; stack_depth = 7
                CONST 12
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 8
                LOCAL_GET $-1 ; stack_depth = 8
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 6
                LOCAL_GET $-1 ; stack_depth = 7
                CONST 12
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 8
                LOCAL_GET $6 ; stack_depth = 8
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 } ; stack_depth = 6
                LOCAL_GET $-1 ; stack_depth = 7
                CONST 8
                ADD ; Handling store offset, stack_depth may be wrong ; stack_depth = 8
                LOCAL_GET $3 ; stack_depth = 8
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 } ; stack_depth = 6
            .block_110_end: ; label = @2 entry depth = 5 ; stack_depth = 6
            CONST 1100 ; stack_depth = 7
            LOCAL_GET $1 ; stack_depth = 8
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
            CONST 1088 ; stack_depth = 7
            LOCAL_GET $2 ; stack_depth = 8
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 6
        .block_108_end: ; label = @1 entry depth = 5 ; stack_depth = 6
        LOCAL_GET $0 ; stack_depth = 7
        CONST 8 ; stack_depth = 8
        ADD ; stack_depth = 7
        LOCAL_SET $-1 ; stack_depth = 6
    .block_0_end: ; label = @0 entry depth = 0 ; stack_depth = 6
    LOCAL_GET $7 ; stack_depth = 7
    CONST 16 ; stack_depth = 8
    ADD ; stack_depth = 7
    CONST @global_0 ; stack_depth = 8
    STORE32 ; global.set 0 ; stack_depth = 6
    LOCAL_GET $-1 ; stack_depth = 7
    LOCAL_SET $-1 ; stack_depth = 6
    RET ; stack_depth = 6
     ; Should have returned ; stack_depth = 6
@func_8:
    SEEK_SP 2 ; local_count = 2 ; stack_depth = 0
    CONST 1072 ; stack_depth = 1
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 1
    LOCAL_TEE $0 ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 3 ; stack_depth = 3
    ADD ; stack_depth = 2
    CONST -4 ; stack_depth = 3
    AND ; stack_depth = 2
    LOCAL_TEE $1 ; stack_depth = 2
    ADD ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    .block_0_start: ; label = @1 ; stack_depth = 0
        .block_1_start: ; label = @2 ; stack_depth = 0
            LOCAL_GET $1 ; stack_depth = 1
            CONST 0 ; stack_depth = 2
            EQ ; stack_depth = 1
            JIF .block_1_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
            LOCAL_GET $-1 ; stack_depth = 1
            LOCAL_GET $0 ; stack_depth = 2
            LE_U ; stack_depth = 1
            JIF .block_0_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
        .block_1_end: ; label = @1 entry depth = 0 ; stack_depth = 0
        .block_2_start: ; label = @2 ; stack_depth = 0
            CALL @func_6 ; stack_depth = 0
            SEEK_SP 1 ; Adjust stack after call (args: 0, rets: 1) ; stack_depth = 1
            LOCAL_GET $-1 ; stack_depth = 2
            GE_U ; stack_depth = 1
            JIF .block_2_end ; relative depth = 0 entry depth = 0 ; stack_depth = 0
            LOCAL_GET $-1 ; stack_depth = 1
            CALL @func_4 ; stack_depth = 1
            CONST 0 ; stack_depth = 2
            EQ ; stack_depth = 1
            JIF .block_0_end ; relative depth = 1 entry depth = 0 ; stack_depth = 0
        .block_2_end: ; label = @1 entry depth = 0 ; stack_depth = 0
        CONST 1072 ; stack_depth = 1
        LOCAL_GET $-1 ; stack_depth = 2
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
        LOCAL_GET $0 ; stack_depth = 1
        LOCAL_SET $-1 ; stack_depth = 0
        RET ; stack_depth = 0
    .block_0_end: ; label = @0 entry depth = 0 ; stack_depth = 0
    CALL @func_5 ; stack_depth = 0
    SEEK_SP 1 ; Adjust stack after call (args: 0, rets: 1) ; stack_depth = 1
    CONST 48 ; stack_depth = 2
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 } ; stack_depth = 0
    CONST -1 ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_9:
    SEEK_SP 1 ; local_count = 1 ; stack_depth = 0
    CONST @global_0 ; stack_depth = 1
    LOAD32 ; global.get 0 ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_10:
    LOCAL_GET $-1 ; stack_depth = 1
    CONST @global_0 ; stack_depth = 2
    STORE32 ; global.set 0 ; stack_depth = 0
     ; End with no matching block-> Inserting return ; stack_depth = 0
    RET ; stack_depth = 0
@func_11:
    CONST @global_0 ; stack_depth = 1
    LOAD32 ; global.get 0 ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    SUB ; stack_depth = 1
    CONST -16 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_TEE $-1 ; stack_depth = 1
    CONST @global_0 ; stack_depth = 2
    STORE32 ; global.set 0 ; stack_depth = 0
    LOCAL_GET $-1 ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_12:
    CONST 5244464 ; stack_depth = 1
    CONST @global_2 ; stack_depth = 2
    STORE32 ; global.set 2 ; stack_depth = 0
    CONST 1584 ; stack_depth = 1
    CONST @global_1 ; stack_depth = 2
    STORE32 ; global.set 1 ; stack_depth = 0
     ; End with no matching block-> Inserting return ; stack_depth = 0
    RET ; stack_depth = 0
@func_13:
    SEEK_SP 1 ; local_count = 1 ; stack_depth = 0
    CONST @global_0 ; stack_depth = 1
    LOAD32 ; global.get 0 ; stack_depth = 1
    CONST @global_1 ; stack_depth = 2
    LOAD32 ; global.get 1 ; stack_depth = 2
    SUB ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_14:
    SEEK_SP 1 ; local_count = 1 ; stack_depth = 0
    CONST @global_2 ; stack_depth = 1
    LOAD32 ; global.get 2 ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_15:
    SEEK_SP 1 ; local_count = 1 ; stack_depth = 0
    CONST @global_1 ; stack_depth = 1
    LOAD32 ; global.get 1 ; stack_depth = 1
    LOCAL_SET $0 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_16:
    LOCAL_GET $-1 ; stack_depth = 1
    CALL @func_17 ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_17:
    LOCAL_GET $-1 ; stack_depth = 1
    CONST 8 ; stack_depth = 2
    SHL ; stack_depth = 1
    CONST 16711680 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 24 ; stack_depth = 3
    SHL ; stack_depth = 2
    OR ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 8 ; stack_depth = 3
    SHR_U ; stack_depth = 2
    CONST 65280 ; stack_depth = 3
    AND ; stack_depth = 2
    LOCAL_GET $-1 ; stack_depth = 3
    CONST 24 ; stack_depth = 4
    SHR_U ; stack_depth = 3
    OR ; stack_depth = 2
    OR ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_18:
    LOCAL_GET $-1 ; stack_depth = 1
    CALL @func_19 ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_19:
    LOCAL_GET $-1 ; stack_depth = 1
    CONST 8 ; stack_depth = 2
    SHL ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 8 ; stack_depth = 3
    SHR_U ; stack_depth = 2
    OR ; stack_depth = 1
    CONST 65535 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_20:
    LOCAL_GET $-1 ; stack_depth = 1
    CALL @func_21 ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_21:
    LOCAL_GET $-1 ; stack_depth = 1
    CONST 8 ; stack_depth = 2
    SHL ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 8 ; stack_depth = 3
    SHR_U ; stack_depth = 2
    OR ; stack_depth = 1
    CONST 65535 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_SET $-1 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0
@func_22:
    SEEK_SP 1 ; local_count = 1 ; stack_depth = 0
    CONST -1 ; stack_depth = 1
    LOCAL_GET $-1 ; stack_depth = 2
    CONST 31 ; stack_depth = 3
    AND ; stack_depth = 2
    LOCAL_TEE $0 ; stack_depth = 2
    SHR_U ; stack_depth = 1
    LOCAL_GET $-2 ; stack_depth = 2
    AND ; stack_depth = 1
    LOCAL_GET $0 ; stack_depth = 2
    SHL ; stack_depth = 1
    CONST -1 ; stack_depth = 2
    CONST 0 ; stack_depth = 3
    LOCAL_GET $-1 ; stack_depth = 4
    SUB ; stack_depth = 3
    CONST 31 ; stack_depth = 4
    AND ; stack_depth = 3
    LOCAL_TEE $-1 ; stack_depth = 3
    SHL ; stack_depth = 2
    LOCAL_GET $-2 ; stack_depth = 3
    AND ; stack_depth = 2
    LOCAL_GET $-1 ; stack_depth = 3
    SHR_U ; stack_depth = 2
    OR ; stack_depth = 1
    LOCAL_SET $-2 ; stack_depth = 0
    RET ; stack_depth = 0
     ; Should have returned ; stack_depth = 0


!DATA:
@dummy_0:
    u8[1024]= 0

@data_0:
    u8[52]= 72 101 108 108 111 44 32 87 111 114 108 100 33 33 33 0 80 76 65 67 69 72 79 76 68 69 82 95 83 84 82 73 78 71 95 51 50 95 67 72 65 82 83 95 0 0 0 0 48 6 80 0

@padding_1:
    u8[4]= 0

@global_0:
    u32[1]= 5244464

@global_1:
    u32[1]= 0

@global_2:
    u32[1]= 0

@global_3:
    u32[1]= 5244464

@global_4:
    u32[1]= 0

@global_5:
    u32[1]= 0

@global_6:
    u32[1]= 0

@dummy_2:
    u8[16776136]= 0

