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
    SEEK_SP -2  ;
    RET


@i32_clz:
    ; i32_clz(value) -> result
    ; Count leading zeros in a 32-bit integer
    SEEK_SP 2
    CONST 0
    LOCAL_SET $0
    CONST -2147483648
    LOCAL_SET $1
    .block_0_start: ;; label = @1
        .loop_0_start: ;; label = @2
            LOCAL_GET $1
            CONST 0
            EQ
            JIF .block_0_end ;relative depth = 1
            LOCAL_GET $-1
            LOCAL_GET $1
            AND
            CONST 0
            NE
            JIF .block_0_end ;relative depth = 1
            LOCAL_GET $0
            CONST 1
            ADD
            LOCAL_SET $0
            LOCAL_GET $1
            CONST 1
            SHR_U
            LOCAL_SET $1
            JMP .loop_0_start ;relative depth = 0
        .loop_0_end:
    .block_0_end:
    LOCAL_GET $0
    LOCAL_SET $-1
    SEEK_SP -2
    RET


@func_0:
    SEEK_SP 9
    LOAD32 @global_0
    CONST 80
    SUB
    LOCAL_TEE $2
    STORE32 @global_0
    CONST 1030
    LOAD32 ; memarg = MemArg { align: 0, max_align: 2, offset: 0, memory: 0 }
    LOCAL_SET $1
    LOCAL_GET $2
    CONST 1034
    LOAD32 ; memarg = MemArg { align: 0, max_align: 2, offset: 0, memory: 0 }
    LOCAL_SET $0
    LOCAL_GET $1
    CONST 62
    ADD
    STORE32 ; memarg = MemArg { align: 1, max_align: 2, offset: 62, memory: 0 }
    LOCAL_GET $2
    LOCAL_GET $0
    CONST 66
    ADD
    STORE32 ; memarg = MemArg { align: 1, max_align: 2, offset: 66, memory: 0 }
    CONST 1024
    LOAD32 ; memarg = MemArg { align: 0, max_align: 2, offset: 0, memory: 0 }
    LOCAL_SET $1
    LOCAL_GET $2
    CONST 1028
    LOAD32 ; memarg = MemArg { align: 0, max_align: 2, offset: 0, memory: 0 }
    LOCAL_SET $0
    LOCAL_GET $1
    CONST 56
    ADD
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 56, memory: 0 }
    LOCAL_GET $2
    LOCAL_GET $0
    CONST 60
    ADD
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 60, memory: 0 }
    .block_0_start: ;; label = @1
        LOCAL_GET $2
        CONST 56
        ADD
        LOCAL_SET $1
        LOCAL_GET $2
        CONST 16
        ADD
        LOCAL_TEE $7
        LOCAL_TEE $4
        CONST 0
        EQ
        JZ .if_0_else ;; label = @2
            LOCAL_GET $2
            CONST 21
            CONST 76
            ADD
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }
            CONST -42
            JMP .block_0_end ;relative depth = 1
        .if_0_else:
        .if_0_end:
        LOCAL_GET $4
        LOCAL_SET $0
        .loop_0_start: ;; label = @2
            LOCAL_GET $1
            CONST 2
            ADD
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }
            LOCAL_SET $3
            LOCAL_GET $1
            CONST 1
            ADD
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }
            LOCAL_SET $6
            LOCAL_GET $0
            LOCAL_GET $1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
            LOCAL_TEE $8
            CONST 2
            SHR_U
            CALL @func_1
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
            LOCAL_GET $0
            LOCAL_GET $8
            CONST 4
            SHL
            CONST 48
            AND
            LOCAL_GET $6
            CONST 4
            SHR_U
            OR
            CALL @func_1
            CONST 1
            ADD
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }
            LOCAL_GET $0
            LOCAL_GET $6
            CONST 2
            SHL
            CONST 60
            AND
            LOCAL_GET $3
            CONST 6
            SHR_U
            OR
            CALL @func_1
            CONST 2
            ADD
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }
            LOCAL_GET $0
            LOCAL_GET $3
            CONST 63
            AND
            CALL @func_1
            CONST 3
            ADD
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }
            LOCAL_GET $0
            CONST 4
            ADD
            LOCAL_SET $0
            LOCAL_GET $1
            CONST 3
            ADD
            LOCAL_SET $1
            LOCAL_GET $5
            CONST 3
            ADD
            LOCAL_TEE $5
            CONST 12
            LT_U
            JIF .loop_0_start ;relative depth = 0
        .loop_0_end:
        LOCAL_GET $2
        LOCAL_GET $5
        CONST 13
        LT_U
        JZ .if_1_else ;; label = @2
            LOCAL_GET $1
            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
            LOCAL_SET $6
            CONST 0
            LOCAL_SET $3
            LOCAL_GET $5
            CONST 1
            ADD
            CONST 13
            GE_U
            LOCAL_TEE $5
            JZ .if_2_else ;; label = @3
                LOCAL_GET $3
            .if_2_else:
                LOCAL_GET $1
                CONST 1
                ADD
                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }
            .if_2_end:
            LOCAL_SET $3
            LOCAL_GET $0
            LOCAL_GET $6
            CONST 252
            AND
            CONST 2
            SHR_U
            CALL @func_1
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
            LOCAL_GET $0
            LOCAL_GET $6
            CONST 4
            SHL
            CONST 48
            AND
            LOCAL_GET $3
            CONST 4
            SHR_U
            OR
            CALL @func_1
            CONST 1
            ADD
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }
            CONST 61
            LOCAL_SET $1
            LOCAL_GET $5
            JZ .if_3_else ;; label = @3
                LOCAL_GET $1
            .if_3_else:
                LOCAL_GET $3
                CONST 2
                SHL
                CONST 60
                AND
                CALL @func_1
            .if_3_end:
            LOCAL_SET $1
            LOCAL_GET $0
            CONST 61
            CONST 3
            ADD
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 3, memory: 0 }
            LOCAL_GET $0
            LOCAL_GET $1
            CONST 2
            ADD
            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }
            LOCAL_GET $0
            CONST 4
            ADD
        .if_1_else:
            LOCAL_GET $0
        .if_1_end:
        LOCAL_TEE $0
        LOCAL_GET $4
        SUB
        CONST 76
        ADD
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }
        LOCAL_GET $0
        CONST 0
        STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
        CONST 0
    .block_0_end:
    LOCAL_TEE $0
    JZ .if_4_else ;; label = @1
        LOCAL_GET $0
    .if_4_else:
        .block_1_start: ;; label = @2
            CONST 0
            LOCAL_SET $0
            CONST 0
            LOCAL_SET $4
            CONST 0
            LOCAL_SET $3
            .block_2_start: ;; label = @3
                .block_3_start: ;; label = @4
                    .block_4_start: ;; label = @5
                        CONST 0
                        LOCAL_GET $2
                        CONST 76
                        ADD
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 76, memory: 0 }
                        LOCAL_TEE $1
                        CONST 0
                        EQ
                        JIF .block_4_end ;relative depth = 0
                        SEEK_SP -1
                        .loop_1_start: ;; label = @6
                            .block_5_start: ;; label = @7
                                LOCAL_GET $0
                                LOCAL_GET $7
                                ADD
                                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
                                LOCAL_TEE $8
                                CONST 32
                                NE
                                JIF .block_5_end ;relative depth = 0
                                LOCAL_GET $0
                                CONST 1
                                ADD
                                LOCAL_TEE $0
                                LOCAL_GET $1
                                GE_U
                                JIF .block_5_end ;relative depth = 0
                                LOCAL_GET $1
                                LOCAL_GET $0
                                LOCAL_GET $0
                                LOCAL_GET $1
                                LT_U
                                CALL @select
                                LOCAL_SET $5
                                .loop_2_start: ;; label = @8
                                    LOCAL_GET $0
                                    LOCAL_GET $7
                                    ADD
                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
                                    CONST 32
                                    NE
                                    JIF .block_5_end ;relative depth = 1
                                    LOCAL_GET $0
                                    CONST 1
                                    ADD
                                    LOCAL_TEE $0
                                    LOCAL_GET $5
                                    NE
                                    JIF .loop_2_start ;relative depth = 0
                                .loop_2_end:
                                LOCAL_GET $5
                                LOCAL_SET $0
                            .block_5_end:
                            .block_6_start: ;; label = @7
                                LOCAL_GET $0
                                LOCAL_GET $1
                                EQ
                                JZ .if_5_else ;; label = @8
                                    LOCAL_GET $1
                                    LOCAL_SET $0
                                    JMP .block_6_end ;relative depth = 1
                                .if_5_else:
                                .if_5_end:
                                LOCAL_GET $0
                                LOCAL_GET $7
                                ADD
                                LOCAL_TEE $5
                                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
                                CONST 24
                                SHL
                                CONST 24
                                SHR_S
                                LOCAL_SET $6
                                .block_7_start: ;; label = @8
                                    .block_8_start: ;; label = @9
                                        .block_9_start: ;; label = @10
                                            .block_10_start: ;; label = @11
                                                LOCAL_GET $1
                                                LOCAL_GET $0
                                                SUB
                                                CONST 2
                                                LT_U
                                                JIF .block_10_end ;relative depth = 0
                                                LOCAL_GET $6
                                                CONST 13
                                                NE
                                                JIF .block_10_end ;relative depth = 0
                                                LOCAL_GET $5
                                                CONST 1
                                                ADD
                                                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }
                                                CONST 10
                                                EQ
                                                JIF .block_7_end ;relative depth = 3
                                                CONST 13
                                                LOCAL_SET $6
                                                LOCAL_GET $8
                                                CONST 32
                                                NE
                                                JIF .block_9_end ;relative depth = 1
                                                CONST -44
                                                JMP .block_1_end ;relative depth = 9
                                            .block_10_end:
                                            LOCAL_GET $6
                                            CONST 10
                                            EQ
                                            JIF .block_7_end ;relative depth = 2
                                            CONST -44
                                            LOCAL_SET $5
                                            LOCAL_GET $8
                                            CONST 32
                                            EQ
                                            JIF .block_2_end ;relative depth = 7
                                            LOCAL_GET $6
                                            CONST 0
                                            LT_S
                                            JIF .block_2_end ;relative depth = 7
                                            LOCAL_GET $6
                                            CONST 61
                                            NE
                                            JIF .block_9_end ;relative depth = 0
                                            LOCAL_GET $3
                                            CONST 1
                                            GT_U
                                            JIF .block_2_end ;relative depth = 7
                                            LOCAL_GET $3
                                            CONST 1
                                            ADD
                                            LOCAL_SET $3
                                            JMP .block_8_end ;relative depth = 1
                                        .block_9_end:
                                        CONST -44
                                        LOCAL_SET $5
                                        LOCAL_GET $3
                                        JIF .block_2_end ;relative depth = 6
                                        CONST 0
                                        LOCAL_SET $3
                                        LOCAL_GET $6
                                        CONST 255
                                        AND
                                        CALL @func_2
                                        CONST 0
                                        LT_S
                                        JIF .block_2_end ;relative depth = 6
                                    .block_8_end:
                                    LOCAL_GET $4
                                    CONST 1
                                    ADD
                                    LOCAL_SET $4
                                .block_7_end:
                                LOCAL_GET $0
                                CONST 1
                                ADD
                                LOCAL_TEE $0
                                LOCAL_GET $1
                                LT_U
                                JIF .loop_1_start ;relative depth = 1
                            .block_6_end:
                        .loop_1_end:
                        CONST 0
                        LOCAL_GET $4
                        CONST 0
                        EQ
                        JIF .block_4_end ;relative depth = 0
                        SEEK_SP -1
                        LOCAL_GET $4
                        CONST 3
                        SHR_U
                        CONST 6
                        MUL
                        LOCAL_GET $3
                        SUB
                        LOCAL_GET $4
                        CONST 7
                        AND
                        CONST 6
                        MUL
                        CONST 7
                        ADD
                        CONST 3
                        SHR_U
                        ADD
                        LOCAL_SET $3
                        CONST -42
                        LOCAL_SET $5
                        LOCAL_GET $2
                        CONST 0
                        EQ
                        JIF .block_3_end ;relative depth = 1
                        LOCAL_GET $3
                        CONST 16
                        GT_U
                        JIF .block_3_end ;relative depth = 1
                        LOCAL_GET $2
                        LOCAL_SET $4
                        LOCAL_GET $0
                        JZ .if_6_else ;; label = @6
                            CONST 0
                            LOCAL_SET $5
                            CONST 0
                            LOCAL_SET $3
                            CONST 0
                            LOCAL_SET $1
                            .loop_3_start: ;; label = @7
                                .block_11_start: ;; label = @8
                                    LOCAL_GET $7
                                    LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
                                    LOCAL_TEE $6
                                    CONST 10
                                    SUB
                                    LOCAL_TEE $8
                                    CONST 22
                                    LE_U
                                    CONST 0
                                    CONST 1
                                    LOCAL_GET $8
                                    SHL
                                    CONST 4194313
                                    AND
                                    CALL @select
                                    JIF .block_11_end ;relative depth = 0
                                    LOCAL_GET $1
                                    CONST 6
                                    SHL
                                    LOCAL_SET $1
                                    .block_12_start: ;; label = @9
                                        LOCAL_GET $6
                                        CONST 61
                                        EQ
                                        JZ .if_7_else ;; label = @10
                                            LOCAL_GET $5
                                            CONST 1
                                            ADD
                                            LOCAL_SET $5
                                            JMP .block_12_end ;relative depth = 1
                                        .if_7_else:
                                        .if_7_end:
                                        LOCAL_GET $6
                                        CALL @func_2
                                        LOCAL_GET $1
                                        OR
                                        LOCAL_SET $1
                                    .block_12_end:
                                    LOCAL_GET $3
                                    CONST 1
                                    ADD
                                    LOCAL_TEE $3
                                    CONST 4
                                    NE
                                    JIF .block_11_end ;relative depth = 0
                                    LOCAL_GET $4
                                    LOCAL_GET $1
                                    CONST 16
                                    SHR_U
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
                                    CONST 0
                                    LOCAL_SET $3
                                    LOCAL_GET $5
                                    CONST 1
                                    GT_U
                                    JZ .if_8_else ;; label = @9
                                        LOCAL_GET $4
                                        CONST 1
                                        ADD
                                        LOCAL_SET $4
                                        JMP .block_11_end ;relative depth = 1
                                    .if_8_else:
                                    .if_8_end:
                                    LOCAL_GET $4
                                    LOCAL_GET $1
                                    CONST 8
                                    SHR_U
                                    CONST 1
                                    ADD
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 1, memory: 0 }
                                    LOCAL_GET $5
                                    JZ .if_9_else ;; label = @9
                                        LOCAL_GET $4
                                        CONST 2
                                        ADD
                                        LOCAL_SET $4
                                        CONST 1
                                        LOCAL_SET $5
                                        JMP .block_11_end ;relative depth = 1
                                    .if_9_else:
                                    .if_9_end:
                                    LOCAL_GET $4
                                    LOCAL_GET $1
                                    CONST 2
                                    ADD
                                    STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 2, memory: 0 }
                                    LOCAL_GET $4
                                    CONST 3
                                    ADD
                                    LOCAL_SET $4
                                    CONST 0
                                    LOCAL_SET $5
                                .block_11_end:
                                LOCAL_GET $7
                                CONST 1
                                ADD
                                LOCAL_SET $7
                                LOCAL_GET $0
                                CONST 1
                                SUB
                                LOCAL_TEE $0
                                JIF .loop_3_start ;relative depth = 0
                            .loop_3_end:
                        .if_6_else:
                        .if_6_end:
                        LOCAL_GET $4
                        LOCAL_GET $2
                        SUB
                    .block_4_end:
                    LOCAL_SET $3
                    CONST 0
                    LOCAL_SET $5
                .block_3_end:
                LOCAL_GET $2
                LOCAL_GET $3
                CONST 72
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 72, memory: 0 }
            .block_2_end:
            LOCAL_GET $5
        .block_1_end:
    .if_4_end:
    LOCAL_SET $0
    LOCAL_GET $2
    CONST 80
    ADD
    STORE32 @global_0
    LOCAL_GET $0
    LOCAL_SET $-0
    SEEK_SP -8
    RET
    LOCAL_SET $-0
    SEEK_SP -8
    RET
@func_1:
    LOCAL_GET $-1
    CONST 16321
    ADD
    CONST 63
    LOCAL_GET $-1
    SUB
    OR
    CONST -1
    XOR
    CONST 8
    SHR_U
    CONST 47
    AND
    LOCAL_GET $-1
    CONST 16322
    ADD
    CONST 62
    LOCAL_GET $-1
    SUB
    OR
    CONST -1
    XOR
    CONST 8
    SHR_U
    CONST 43
    AND
    LOCAL_GET $-1
    CONST 4
    SUB
    LOCAL_GET $-1
    CONST 65484
    ADD
    CONST 61
    LOCAL_GET $-1
    SUB
    OR
    CONST -1
    XOR
    CONST 8
    SHR_U
    AND
    LOCAL_GET $-1
    CONST 71
    ADD
    LOCAL_GET $-1
    CONST 65510
    ADD
    CONST 51
    LOCAL_GET $-1
    SUB
    OR
    CONST 8
    SHR_U
    CONST -1
    XOR
    AND
    LOCAL_GET $-1
    CONST 65
    ADD
    CONST 25
    LOCAL_GET $-1
    SUB
    CONST 8
    SHR_U
    CONST -1
    XOR
    AND
    OR
    OR
    OR
    OR
    CONST 255
    AND
    LOCAL_SET $-1
    SEEK_SP 0
    RET
    LOCAL_SET $-1
    SEEK_SP 0
    RET
@func_2:
    LOCAL_GET $-1
    CONST 17
    ADD
    LOCAL_GET $-1
    CONST 65489
    ADD
    CONST 47
    LOCAL_GET $-1
    SUB
    OR
    CONST -1
    XOR
    CONST 8
    SHR_U
    AND
    LOCAL_GET $-1
    CONST 20
    ADD
    LOCAL_GET $-1
    CONST 65493
    ADD
    CONST 43
    LOCAL_GET $-1
    SUB
    OR
    CONST -1
    XOR
    CONST 8
    SHR_U
    AND
    LOCAL_GET $-1
    CONST 5
    ADD
    LOCAL_GET $-1
    CONST 65488
    ADD
    CONST 57
    LOCAL_GET $-1
    SUB
    OR
    CONST 8
    SHR_U
    CONST -1
    XOR
    AND
    LOCAL_GET $-1
    CONST 70
    SUB
    LOCAL_GET $-1
    CONST 65439
    ADD
    CONST 122
    LOCAL_GET $-1
    SUB
    OR
    CONST 8
    SHR_U
    CONST -1
    XOR
    AND
    LOCAL_GET $-1
    CONST -64
    ADD
    LOCAL_GET $-1
    CONST 65471
    ADD
    CONST 90
    LOCAL_GET $-1
    SUB
    OR
    CONST 8
    SHR_U
    CONST -1
    XOR
    AND
    OR
    OR
    OR
    OR
    CONST 1
    SUB
    CONST 24 ; I32Extend8S
    SHL
    CONST 24
    SHR_S
    LOCAL_SET $-1
    SEEK_SP 0
    RET
    LOCAL_SET $-1
    SEEK_SP 0
    RET
@func_3:
    SEEK_SP 11
    LOAD32 @global_0
    CONST 16
    SUB
    LOCAL_TEE $9
    STORE32 @global_0
    .block_0_start: ;; label = @1
        .block_1_start: ;; label = @2
            .block_2_start: ;; label = @3
                .block_3_start: ;; label = @4
                    .block_4_start: ;; label = @5
                        .block_5_start: ;; label = @6
                            .block_6_start: ;; label = @7
                                .block_7_start: ;; label = @8
                                    .block_8_start: ;; label = @9
                                        .block_9_start: ;; label = @10
                                            LOCAL_GET $-1
                                            CONST 244
                                            LE_U
                                            JZ .if_0_else ;; label = @11
                                                CONST 1048
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                LOCAL_TEE $2
                                                CONST 16
                                                LOCAL_GET $-1
                                                CONST 11
                                                ADD
                                                CONST 504
                                                AND
                                                LOCAL_GET $-1
                                                CONST 11
                                                LT_U
                                                CALL @select
                                                LOCAL_TEE $7
                                                CONST 3
                                                SHR_U
                                                LOCAL_TEE $-1
                                                SHR_U
                                                LOCAL_TEE $0
                                                CONST 3
                                                AND
                                                JZ .if_1_else ;; label = @12
                                                    .block_10_start: ;; label = @13
                                                        LOCAL_GET $0
                                                        CONST -1
                                                        XOR
                                                        CONST 1
                                                        AND
                                                        LOCAL_GET $-1
                                                        ADD
                                                        LOCAL_TEE $1
                                                        CONST 3
                                                        SHL
                                                        LOCAL_TEE $0
                                                        CONST 1088
                                                        ADD
                                                        LOCAL_TEE $-1
                                                        LOCAL_GET $0
                                                        CONST 1096
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                        LOCAL_TEE $0
                                                        CONST 8
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                        LOCAL_TEE $4
                                                        EQ
                                                        JZ .if_2_else ;; label = @14
                                                            CONST 1048
                                                            CONST -2
                                                            LOCAL_GET $1
                                                            CALL @func_8
                                                            LOCAL_GET $2
                                                            AND
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                            JMP .block_10_end ;relative depth = 1
                                                        .if_2_else:
                                                        .if_2_end:
                                                        LOCAL_GET $4
                                                        LOCAL_GET $-1
                                                        CONST 12
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                        LOCAL_GET $-1
                                                        LOCAL_GET $4
                                                        CONST 8
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                    .block_10_end:
                                                    LOCAL_GET $0
                                                    CONST 8
                                                    ADD
                                                    LOCAL_SET $-1
                                                    LOCAL_GET $0
                                                    LOCAL_GET $1
                                                    CONST 3
                                                    SHL
                                                    LOCAL_TEE $1
                                                    CONST 3
                                                    OR
                                                    CONST 4
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    LOCAL_GET $0
                                                    LOCAL_GET $1
                                                    ADD
                                                    LOCAL_TEE $0
                                                    LOCAL_GET $0
                                                    CONST 4
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    CONST 1
                                                    OR
                                                    CONST 4
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    JMP .block_0_end ;relative depth = 11
                                                .if_1_else:
                                                .if_1_end:
                                                LOCAL_GET $7
                                                CONST 1056
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                LOCAL_TEE $5
                                                LE_U
                                                JIF .block_9_end ;relative depth = 1
                                                LOCAL_GET $0
                                                JZ .if_3_else ;; label = @12
                                                    .block_11_start: ;; label = @13
                                                        CONST 2
                                                        LOCAL_GET $-1
                                                        SHL
                                                        LOCAL_TEE $1
                                                        CONST 0
                                                        LOCAL_GET $1
                                                        SUB
                                                        OR
                                                        LOCAL_GET $0
                                                        LOCAL_GET $-1
                                                        SHL
                                                        AND
                                                        CALL @func_7
                                                        LOCAL_TEE $0
                                                        CONST 3
                                                        SHL
                                                        LOCAL_TEE $-1
                                                        CONST 1088
                                                        ADD
                                                        LOCAL_TEE $1
                                                        LOCAL_GET $-1
                                                        CONST 1096
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                        LOCAL_TEE $-1
                                                        CONST 8
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                        LOCAL_TEE $4
                                                        EQ
                                                        JZ .if_4_else ;; label = @14
                                                            CONST 1048
                                                            CONST -2
                                                            LOCAL_GET $0
                                                            CALL @func_8
                                                            LOCAL_GET $2
                                                            AND
                                                            LOCAL_TEE $2
                                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                            JMP .block_11_end ;relative depth = 1
                                                        .if_4_else:
                                                        .if_4_end:
                                                        LOCAL_GET $4
                                                        LOCAL_GET $1
                                                        CONST 12
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                        LOCAL_GET $1
                                                        LOCAL_GET $4
                                                        CONST 8
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                    .block_11_end:
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $7
                                                    CONST 3
                                                    OR
                                                    CONST 4
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $7
                                                    ADD
                                                    LOCAL_TEE $6
                                                    LOCAL_GET $0
                                                    CONST 3
                                                    SHL
                                                    LOCAL_TEE $0
                                                    LOCAL_GET $7
                                                    SUB
                                                    LOCAL_TEE $4
                                                    CONST 1
                                                    OR
                                                    CONST 4
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $0
                                                    ADD
                                                    LOCAL_GET $4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                    LOCAL_GET $5
                                                    JZ .if_5_else ;; label = @13
                                                        LOCAL_GET $5
                                                        CONST -8
                                                        AND
                                                        CONST 1088
                                                        ADD
                                                        LOCAL_SET $0
                                                        CONST 1068
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                        LOCAL_SET $1
                                                        .block_12_start: ;; label = @14
                                                            LOCAL_GET $2
                                                            CONST 1
                                                            LOCAL_GET $5
                                                            CONST 3
                                                            SHR_U
                                                            SHL
                                                            LOCAL_TEE $3
                                                            AND
                                                            CONST 0
                                                            EQ
                                                            JZ .if_6_else ;; label = @15
                                                                CONST 1048
                                                                LOCAL_GET $2
                                                                LOCAL_GET $3
                                                                OR
                                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                                LOCAL_GET $0
                                                                JMP .block_12_end ;relative depth = 1
                                                            .if_6_else:
                                                            .if_6_end:
                                                            LOCAL_GET $0
                                                            CONST 8
                                                            ADD
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                        .block_12_end:
                                                        LOCAL_SET $3
                                                        LOCAL_GET $0
                                                        LOCAL_GET $1
                                                        CONST 8
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                        LOCAL_GET $3
                                                        LOCAL_GET $1
                                                        CONST 12
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                        LOCAL_GET $1
                                                        LOCAL_GET $0
                                                        CONST 12
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                        LOCAL_GET $1
                                                        LOCAL_GET $3
                                                        CONST 8
                                                        ADD
                                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                    .if_5_else:
                                                    .if_5_end:
                                                    LOCAL_GET $-1
                                                    CONST 8
                                                    ADD
                                                    LOCAL_SET $-1
                                                    CONST 1068
                                                    LOCAL_GET $6
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                    CONST 1056
                                                    LOCAL_GET $4
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                    JMP .block_0_end ;relative depth = 11
                                                .if_3_else:
                                                .if_3_end:
                                                CONST 1052
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                LOCAL_TEE $10
                                                CONST 0
                                                EQ
                                                JIF .block_9_end ;relative depth = 1
                                                LOCAL_GET $10
                                                CALL @func_7
                                                CONST 2
                                                SHL
                                                CONST 1352
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                LOCAL_TEE $1
                                                CONST 4
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                CONST -8
                                                AND
                                                LOCAL_GET $7
                                                SUB
                                                LOCAL_SET $3
                                                LOCAL_GET $1
                                                LOCAL_SET $0
                                                .loop_0_start: ;; label = @12
                                                    .block_13_start: ;; label = @13
                                                        LOCAL_GET $0
                                                        CONST 16
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                        LOCAL_TEE $-1
                                                        CONST 0
                                                        EQ
                                                        JZ .if_7_else ;; label = @14
                                                            LOCAL_GET $0
                                                            CONST 20
                                                            ADD
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                                            LOCAL_TEE $-1
                                                            CONST 0
                                                            EQ
                                                            JIF .block_13_end ;relative depth = 1
                                                        .if_7_else:
                                                        .if_7_end:
                                                        LOCAL_GET $-1
                                                        CONST 4
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                        CONST -8
                                                        AND
                                                        LOCAL_GET $7
                                                        SUB
                                                        LOCAL_TEE $0
                                                        LOCAL_GET $3
                                                        LOCAL_GET $0
                                                        LOCAL_GET $3
                                                        LT_U
                                                        LOCAL_TEE $0
                                                        CALL @select
                                                        LOCAL_SET $3
                                                        LOCAL_GET $-1
                                                        LOCAL_GET $1
                                                        LOCAL_GET $0
                                                        CALL @select
                                                        LOCAL_SET $1
                                                        LOCAL_GET $-1
                                                        LOCAL_SET $0
                                                        JMP .loop_0_start ;relative depth = 1
                                                    .block_13_end:
                                                .loop_0_end:
                                                LOCAL_GET $1
                                                CONST 24
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                                                LOCAL_SET $8
                                                LOCAL_GET $1
                                                LOCAL_GET $1
                                                CONST 12
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                LOCAL_TEE $-1
                                                NE
                                                JZ .if_8_else ;; label = @12
                                                    LOCAL_GET $1
                                                    CONST 8
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                    LOCAL_TEE $0
                                                    LOCAL_GET $-1
                                                    CONST 12
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $0
                                                    CONST 8
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                    JMP .block_1_end ;relative depth = 10
                                                .if_8_else:
                                                .if_8_end:
                                                LOCAL_GET $1
                                                CONST 20
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                                LOCAL_TEE $0
                                                JZ .if_9_else ;; label = @12
                                                    LOCAL_GET $1
                                                    CONST 20
                                                    ADD
                                                .if_9_else:
                                                    LOCAL_GET $1
                                                    CONST 16
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                    LOCAL_TEE $0
                                                    CONST 0
                                                    EQ
                                                    JIF .block_8_end ;relative depth = 3
                                                    LOCAL_GET $1
                                                    CONST 16
                                                    ADD
                                                .if_9_end:
                                                LOCAL_SET $4
                                                .loop_1_start: ;; label = @12
                                                    LOCAL_GET $4
                                                    LOCAL_SET $6
                                                    LOCAL_GET $0
                                                    LOCAL_TEE $-1
                                                    CONST 20
                                                    ADD
                                                    LOCAL_SET $4
                                                    LOCAL_GET $-1
                                                    CONST 20
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                                    LOCAL_TEE $0
                                                    JIF .loop_1_start ;relative depth = 0
                                                    LOCAL_GET $-1
                                                    CONST 16
                                                    ADD
                                                    LOCAL_SET $4
                                                    LOCAL_GET $-1
                                                    CONST 16
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                    LOCAL_TEE $0
                                                    JIF .loop_1_start ;relative depth = 0
                                                .loop_1_end:
                                                LOCAL_GET $6
                                                CONST 0
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                JMP .block_1_end ;relative depth = 9
                                            .if_0_else:
                                            .if_0_end:
                                            CONST -1
                                            LOCAL_SET $7
                                            LOCAL_GET $-1
                                            CONST -65
                                            GT_U
                                            JIF .block_9_end ;relative depth = 0
                                            LOCAL_GET $-1
                                            CONST 11
                                            ADD
                                            LOCAL_TEE $0
                                            CONST -8
                                            AND
                                            LOCAL_SET $7
                                            CONST 1052
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_TEE $6
                                            CONST 0
                                            EQ
                                            JIF .block_9_end ;relative depth = 0
                                            CONST 31
                                            LOCAL_SET $5
                                            CONST 0
                                            LOCAL_GET $7
                                            SUB
                                            LOCAL_SET $3
                                            .block_14_start: ;; label = @11
                                                .block_15_start: ;; label = @12
                                                    .block_16_start: ;; label = @13
                                                        LOCAL_GET $-1
                                                        CONST 16777204
                                                        LE_U
                                                        JZ .if_10_else ;; label = @14
                                                            LOCAL_GET $7
                                                            CONST 38
                                                            LOCAL_GET $0
                                                            CONST 8
                                                            SHR_U
                                                            CALL @i32_clz
                                                            LOCAL_TEE $-1
                                                            SUB
                                                            SHR_U
                                                            CONST 1
                                                            AND
                                                            LOCAL_GET $-1
                                                            CONST 1
                                                            SHL
                                                            SUB
                                                            CONST 62
                                                            ADD
                                                        .if_10_else:
                                                            LOCAL_GET $5
                                                        .if_10_end:
                                                        LOCAL_TEE $5
                                                        CONST 2
                                                        SHL
                                                        CONST 1352
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                        LOCAL_TEE $0
                                                        CONST 0
                                                        EQ
                                                        JZ .if_11_else ;; label = @14
                                                            CONST 0
                                                            LOCAL_SET $-1
                                                            JMP .block_16_end ;relative depth = 1
                                                        .if_11_else:
                                                        .if_11_end:
                                                        CONST 0
                                                        LOCAL_SET $-1
                                                        LOCAL_GET $7
                                                        CONST 25
                                                        LOCAL_GET $5
                                                        CONST 1
                                                        SHR_U
                                                        SUB
                                                        CONST 0
                                                        LOCAL_GET $5
                                                        CONST 31
                                                        NE
                                                        CALL @select
                                                        SHL
                                                        LOCAL_SET $1
                                                        .loop_2_start: ;; label = @14
                                                            .block_17_start: ;; label = @15
                                                                LOCAL_GET $0
                                                                CONST 4
                                                                ADD
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                                CONST -8
                                                                AND
                                                                LOCAL_GET $7
                                                                SUB
                                                                LOCAL_TEE $2
                                                                LOCAL_GET $3
                                                                GE_U
                                                                JIF .block_17_end ;relative depth = 0
                                                                LOCAL_GET $0
                                                                LOCAL_SET $4
                                                                LOCAL_GET $2
                                                                LOCAL_TEE $3
                                                                JIF .block_17_end ;relative depth = 0
                                                                CONST 0
                                                                LOCAL_SET $3
                                                                LOCAL_GET $0
                                                                LOCAL_SET $-1
                                                                JMP .block_15_end ;relative depth = 3
                                                            .block_17_end:
                                                            LOCAL_GET $-1
                                                            LOCAL_GET $0
                                                            CONST 20
                                                            ADD
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                                            LOCAL_TEE $2
                                                            LOCAL_GET $2
                                                            LOCAL_GET $0
                                                            LOCAL_GET $1
                                                            CONST 29
                                                            SHR_U
                                                            CONST 4
                                                            AND
                                                            ADD
                                                            CONST 16
                                                            ADD
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                            LOCAL_TEE $0
                                                            EQ
                                                            CALL @select
                                                            LOCAL_GET $-1
                                                            LOCAL_GET $2
                                                            CALL @select
                                                            LOCAL_SET $-1
                                                            LOCAL_GET $1
                                                            CONST 1
                                                            SHL
                                                            LOCAL_SET $1
                                                            LOCAL_GET $0
                                                            JIF .loop_2_start ;relative depth = 0
                                                        .loop_2_end:
                                                    .block_16_end:
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $4
                                                    OR
                                                    JZ .if_12_else ;; label = @13
                                                        LOCAL_GET $-1
                                                    .if_12_else:
                                                        CONST 0
                                                        LOCAL_SET $4
                                                        CONST 2
                                                        LOCAL_GET $5
                                                        SHL
                                                        LOCAL_TEE $-1
                                                        CONST 0
                                                        LOCAL_GET $-1
                                                        SUB
                                                        OR
                                                        LOCAL_GET $6
                                                        AND
                                                        LOCAL_TEE $-1
                                                        CONST 0
                                                        EQ
                                                        JIF .block_9_end ;relative depth = 3
                                                        LOCAL_GET $-1
                                                        CALL @func_7
                                                        CONST 2
                                                        SHL
                                                        CONST 1352
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                    .if_12_end:
                                                    LOCAL_TEE $-1
                                                    CONST 0
                                                    EQ
                                                    JIF .block_14_end ;relative depth = 1
                                                .block_15_end:
                                                .loop_3_start: ;; label = @12
                                                    LOCAL_GET $-1
                                                    CONST 4
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    CONST -8
                                                    AND
                                                    LOCAL_GET $7
                                                    SUB
                                                    LOCAL_TEE $1
                                                    LOCAL_GET $3
                                                    LT_U
                                                    LOCAL_SET $0
                                                    LOCAL_GET $1
                                                    LOCAL_GET $3
                                                    LOCAL_GET $0
                                                    CALL @select
                                                    LOCAL_SET $3
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $4
                                                    LOCAL_GET $0
                                                    CALL @select
                                                    LOCAL_SET $4
                                                    LOCAL_GET $-1
                                                    CONST 16
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                    LOCAL_TEE $0
                                                    JZ .if_13_else ;; label = @13
                                                        LOCAL_GET $0
                                                    .if_13_else:
                                                        LOCAL_GET $-1
                                                        CONST 20
                                                        ADD
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                                    .if_13_end:
                                                    LOCAL_TEE $-1
                                                    JIF .loop_3_start ;relative depth = 0
                                                .loop_3_end:
                                            .block_14_end:
                                            LOCAL_GET $4
                                            CONST 0
                                            EQ
                                            JIF .block_9_end ;relative depth = 0
                                            LOCAL_GET $3
                                            CONST 1056
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_GET $7
                                            SUB
                                            GE_U
                                            JIF .block_9_end ;relative depth = 0
                                            LOCAL_GET $4
                                            CONST 24
                                            ADD
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                                            LOCAL_SET $5
                                            LOCAL_GET $4
                                            LOCAL_GET $4
                                            CONST 12
                                            ADD
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                            LOCAL_TEE $-1
                                            NE
                                            JZ .if_14_else ;; label = @11
                                                LOCAL_GET $4
                                                CONST 8
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                LOCAL_TEE $0
                                                LOCAL_GET $-1
                                                CONST 12
                                                ADD
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                                LOCAL_GET $-1
                                                LOCAL_GET $0
                                                CONST 8
                                                ADD
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                JMP .block_2_end ;relative depth = 8
                                            .if_14_else:
                                            .if_14_end:
                                            LOCAL_GET $4
                                            CONST 20
                                            ADD
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                            LOCAL_TEE $0
                                            JZ .if_15_else ;; label = @11
                                                LOCAL_GET $4
                                                CONST 20
                                                ADD
                                            .if_15_else:
                                                LOCAL_GET $4
                                                CONST 16
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                LOCAL_TEE $0
                                                CONST 0
                                                EQ
                                                JIF .block_7_end ;relative depth = 3
                                                LOCAL_GET $4
                                                CONST 16
                                                ADD
                                            .if_15_end:
                                            LOCAL_SET $1
                                            .loop_4_start: ;; label = @11
                                                LOCAL_GET $1
                                                LOCAL_SET $2
                                                LOCAL_GET $0
                                                LOCAL_TEE $-1
                                                CONST 20
                                                ADD
                                                LOCAL_SET $1
                                                LOCAL_GET $-1
                                                CONST 20
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                                LOCAL_TEE $0
                                                JIF .loop_4_start ;relative depth = 0
                                                LOCAL_GET $-1
                                                CONST 16
                                                ADD
                                                LOCAL_SET $1
                                                LOCAL_GET $-1
                                                CONST 16
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                                LOCAL_TEE $0
                                                JIF .loop_4_start ;relative depth = 0
                                            .loop_4_end:
                                            LOCAL_GET $2
                                            CONST 0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            JMP .block_2_end ;relative depth = 7
                                        .block_9_end:
                                        LOCAL_GET $7
                                        CONST 1056
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_TEE $4
                                        LE_U
                                        JZ .if_16_else ;; label = @10
                                            CONST 1068
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_SET $-1
                                            .block_18_start: ;; label = @11
                                                LOCAL_GET $4
                                                LOCAL_GET $7
                                                SUB
                                                LOCAL_TEE $0
                                                CONST 16
                                                GE_U
                                                JZ .if_17_else ;; label = @12
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $7
                                                    ADD
                                                    LOCAL_TEE $1
                                                    LOCAL_GET $0
                                                    CONST 1
                                                    OR
                                                    CONST 4
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $4
                                                    ADD
                                                    LOCAL_GET $0
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                    LOCAL_GET $-1
                                                    LOCAL_GET $7
                                                    CONST 3
                                                    OR
                                                    CONST 4
                                                    ADD
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    JMP .block_18_end ;relative depth = 1
                                                .if_17_else:
                                                .if_17_end:
                                                LOCAL_GET $-1
                                                LOCAL_GET $4
                                                CONST 3
                                                OR
                                                CONST 4
                                                ADD
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                LOCAL_GET $-1
                                                LOCAL_GET $4
                                                ADD
                                                LOCAL_TEE $0
                                                LOCAL_GET $0
                                                CONST 4
                                                ADD
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                CONST 1
                                                OR
                                                CONST 4
                                                ADD
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                CONST 0
                                                LOCAL_SET $1
                                                CONST 0
                                                LOCAL_SET $0
                                            .block_18_end:
                                            CONST 1056
                                            LOCAL_GET $0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1068
                                            LOCAL_GET $1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_GET $-1
                                            CONST 8
                                            ADD
                                            LOCAL_SET $-1
                                            JMP .block_0_end ;relative depth = 9
                                        .if_16_else:
                                        .if_16_end:
                                        LOCAL_GET $7
                                        CONST 1060
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_TEE $1
                                        LT_U
                                        JZ .if_18_else ;; label = @10
                                            CONST 1060
                                            LOCAL_GET $1
                                            LOCAL_GET $7
                                            SUB
                                            LOCAL_TEE $0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1072
                                            CONST 1072
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_TEE $-1
                                            LOCAL_GET $7
                                            ADD
                                            LOCAL_TEE $1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_GET $1
                                            LOCAL_GET $0
                                            CONST 1
                                            OR
                                            CONST 4
                                            ADD
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                            LOCAL_GET $-1
                                            LOCAL_GET $7
                                            CONST 3
                                            OR
                                            CONST 4
                                            ADD
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                            LOCAL_GET $-1
                                            CONST 8
                                            ADD
                                            LOCAL_SET $-1
                                            JMP .block_0_end ;relative depth = 9
                                        .if_18_else:
                                        .if_18_end:
                                        CONST 0
                                        LOCAL_SET $-1
                                        LOCAL_GET $7
                                        CONST 47
                                        ADD
                                        LOCAL_TEE $3
                                        .block_19_start: ;; label = @10
                                            CONST 1520
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            JZ .if_19_else ;; label = @11
                                                CONST 1528
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                JMP .block_19_end ;relative depth = 1
                                            .if_19_else:
                                            .if_19_end:
                                            CONST 1532
                                            CONST -1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1536
                                            CONST -1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1524
                                            CONST 4096
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1528
                                            CONST 4096
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1520
                                            LOCAL_GET $9
                                            CONST 12
                                            ADD
                                            CONST -16
                                            AND
                                            CONST 1431655768
                                            XOR
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1540
                                            CONST 0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1492
                                            CONST 0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 4096
                                        .block_19_end:
                                        LOCAL_TEE $0
                                        ADD
                                        LOCAL_TEE $2
                                        CONST 0
                                        LOCAL_GET $0
                                        SUB
                                        LOCAL_TEE $6
                                        AND
                                        LOCAL_TEE $0
                                        LOCAL_GET $7
                                        LE_U
                                        JIF .block_0_end ;relative depth = 8
                                        CONST 1488
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_TEE $4
                                        JZ .if_20_else ;; label = @10
                                            CONST 1480
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_TEE $5
                                            LOCAL_GET $0
                                            ADD
                                            LOCAL_TEE $8
                                            LOCAL_GET $5
                                            LE_U
                                            JIF .block_0_end ;relative depth = 9
                                            LOCAL_GET $4
                                            LOCAL_GET $8
                                            LT_U
                                            JIF .block_0_end ;relative depth = 9
                                        .if_20_else:
                                        .if_20_end:
                                        .block_20_start: ;; label = @10
                                            CONST 1492
                                            LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }
                                            CONST 4
                                            AND
                                            CONST 0
                                            EQ
                                            JZ .if_21_else ;; label = @11
                                                .block_21_start: ;; label = @12
                                                    .block_22_start: ;; label = @13
                                                        .block_23_start: ;; label = @14
                                                            .block_24_start: ;; label = @15
                                                                CONST 1072
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                                LOCAL_TEE $4
                                                                JZ .if_22_else ;; label = @16
                                                                    CONST 1496
                                                                    LOCAL_SET $-1
                                                                    .loop_5_start: ;; label = @17
                                                                        LOCAL_GET $-1
                                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                                        LOCAL_TEE $5
                                                                        LOCAL_GET $4
                                                                        LE_U
                                                                        JZ .if_23_else ;; label = @18
                                                                            LOCAL_GET $4
                                                                            LOCAL_GET $5
                                                                            LOCAL_GET $-1
                                                                            CONST 4
                                                                            ADD
                                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                                            ADD
                                                                            LT_U
                                                                            JIF .block_24_end ;relative depth = 3
                                                                        .if_23_else:
                                                                        .if_23_end:
                                                                        LOCAL_GET $-1
                                                                        CONST 8
                                                                        ADD
                                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                                        LOCAL_TEE $-1
                                                                        JIF .loop_5_start ;relative depth = 0
                                                                    .loop_5_end:
                                                                .if_22_else:
                                                                .if_22_end:
                                                                CONST 0
                                                                CALL @func_4
                                                                LOCAL_TEE $1
                                                                CONST -1
                                                                EQ
                                                                JIF .block_21_end ;relative depth = 3
                                                                LOCAL_GET $0
                                                                LOCAL_SET $2
                                                                LOCAL_GET $7
                                                                CONST 1524
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                                LOCAL_TEE $-1
                                                                CONST 1
                                                                SUB
                                                                LOCAL_TEE $4
                                                                LOCAL_GET $1
                                                                AND
                                                                JZ .if_24_else ;; label = @16
                                                                    LOCAL_GET $0
                                                                    LOCAL_GET $1
                                                                    SUB
                                                                    LOCAL_GET $1
                                                                    LOCAL_GET $4
                                                                    ADD
                                                                    CONST 0
                                                                    LOCAL_GET $-1
                                                                    SUB
                                                                    AND
                                                                    ADD
                                                                .if_24_else:
                                                                    LOCAL_GET $2
                                                                .if_24_end:
                                                                LOCAL_TEE $2
                                                                GE_U
                                                                JIF .block_21_end ;relative depth = 3
                                                                CONST 1488
                                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                                LOCAL_TEE $-1
                                                                JZ .if_25_else ;; label = @16
                                                                    CONST 1480
                                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                                    LOCAL_TEE $4
                                                                    LOCAL_GET $2
                                                                    ADD
                                                                    LOCAL_TEE $6
                                                                    LOCAL_GET $4
                                                                    LE_U
                                                                    JIF .block_21_end ;relative depth = 4
                                                                    LOCAL_GET $-1
                                                                    LOCAL_GET $6
                                                                    LT_U
                                                                    JIF .block_21_end ;relative depth = 4
                                                                .if_25_else:
                                                                .if_25_end:
                                                                LOCAL_GET $2
                                                                CALL @func_4
                                                                LOCAL_TEE $-1
                                                                LOCAL_GET $1
                                                                NE
                                                                JIF .block_23_end ;relative depth = 1
                                                                JMP .block_20_end ;relative depth = 5
                                                            .block_24_end:
                                                            LOCAL_GET $2
                                                            LOCAL_GET $1
                                                            SUB
                                                            LOCAL_GET $6
                                                            AND
                                                            LOCAL_TEE $2
                                                            CALL @func_4
                                                            LOCAL_TEE $1
                                                            LOCAL_GET $-1
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                            LOCAL_GET $-1
                                                            CONST 4
                                                            ADD
                                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                            ADD
                                                            EQ
                                                            JIF .block_22_end ;relative depth = 1
                                                            LOCAL_GET $1
                                                            LOCAL_SET $-1
                                                        .block_23_end:
                                                        LOCAL_GET $-1
                                                        CONST -1
                                                        EQ
                                                        JIF .block_21_end ;relative depth = 1
                                                        LOCAL_GET $7
                                                        CONST 48
                                                        ADD
                                                        LOCAL_GET $2
                                                        LE_U
                                                        JZ .if_26_else ;; label = @14
                                                            LOCAL_GET $-1
                                                            LOCAL_SET $1
                                                            JMP .block_20_end ;relative depth = 4
                                                        .if_26_else:
                                                        .if_26_end:
                                                        CONST 1528
                                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                        LOCAL_TEE $1
                                                        LOCAL_GET $3
                                                        LOCAL_GET $2
                                                        SUB
                                                        ADD
                                                        CONST 0
                                                        LOCAL_GET $1
                                                        SUB
                                                        AND
                                                        LOCAL_TEE $1
                                                        CALL @func_4
                                                        CONST -1
                                                        EQ
                                                        JIF .block_21_end ;relative depth = 1
                                                        LOCAL_GET $1
                                                        LOCAL_GET $2
                                                        ADD
                                                        LOCAL_SET $2
                                                        LOCAL_GET $-1
                                                        LOCAL_SET $1
                                                        JMP .block_20_end ;relative depth = 3
                                                    .block_22_end:
                                                    LOCAL_GET $1
                                                    CONST -1
                                                    NE
                                                    JIF .block_20_end ;relative depth = 2
                                                .block_21_end:
                                                CONST 1492
                                                CONST 1492
                                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                CONST 4
                                                OR
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            .if_21_else:
                                            .if_21_end:
                                            LOCAL_GET $0
                                            CALL @func_4
                                            LOCAL_SET $1
                                            CONST 0
                                            CALL @func_4
                                            LOCAL_SET $-1
                                            LOCAL_GET $1
                                            CONST -1
                                            EQ
                                            JIF .block_4_end ;relative depth = 5
                                            LOCAL_GET $-1
                                            CONST -1
                                            EQ
                                            JIF .block_4_end ;relative depth = 5
                                            LOCAL_GET $-1
                                            LOCAL_GET $1
                                            LE_U
                                            JIF .block_4_end ;relative depth = 5
                                            LOCAL_GET $-1
                                            LOCAL_GET $1
                                            SUB
                                            LOCAL_TEE $2
                                            LOCAL_GET $7
                                            CONST 40
                                            ADD
                                            LE_U
                                            JIF .block_4_end ;relative depth = 5
                                        .block_20_end:
                                        CONST 1480
                                        CONST 1480
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_GET $2
                                        ADD
                                        LOCAL_TEE $-1
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        CONST 1484
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_GET $-1
                                        LT_U
                                        JZ .if_27_else ;; label = @10
                                            CONST 1484
                                            LOCAL_GET $-1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        .if_27_else:
                                        .if_27_end:
                                        .block_25_start: ;; label = @10
                                            CONST 1072
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_TEE $3
                                            JZ .if_28_else ;; label = @11
                                                CONST 1496
                                                LOCAL_SET $-1
                                                .loop_6_start: ;; label = @12
                                                    LOCAL_GET $1
                                                    LOCAL_GET $-1
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                    LOCAL_TEE $0
                                                    LOCAL_GET $-1
                                                    CONST 4
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                                    LOCAL_TEE $4
                                                    ADD
                                                    EQ
                                                    JIF .block_25_end ;relative depth = 2
                                                    LOCAL_GET $-1
                                                    CONST 8
                                                    ADD
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                                    LOCAL_TEE $-1
                                                    JIF .loop_6_start ;relative depth = 0
                                                .loop_6_end:
                                                JMP .block_6_end ;relative depth = 4
                                            .if_28_else:
                                            .if_28_end:
                                            CONST 1064
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_TEE $-1
                                            CONST 0
                                            LOCAL_GET $-1
                                            LOCAL_GET $1
                                            LE_U
                                            CALL @select
                                            CONST 0
                                            EQ
                                            JZ .if_29_else ;; label = @11
                                                CONST 1064
                                                LOCAL_GET $1
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            .if_29_else:
                                            .if_29_end:
                                            CONST 0
                                            LOCAL_SET $-1
                                            CONST 1500
                                            LOCAL_GET $2
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1496
                                            LOCAL_GET $1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1080
                                            CONST -1
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1084
                                            CONST 1520
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1508
                                            CONST 0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            .loop_7_start: ;; label = @11
                                                LOCAL_GET $-1
                                                CONST 3
                                                SHL
                                                LOCAL_TEE $0
                                                CONST 1088
                                                ADD
                                                LOCAL_SET $4
                                                LOCAL_GET $0
                                                CONST 1096
                                                ADD
                                                LOCAL_GET $4
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                LOCAL_GET $0
                                                CONST 1100
                                                ADD
                                                LOCAL_GET $4
                                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                                LOCAL_GET $-1
                                                CONST 1
                                                ADD
                                                LOCAL_TEE $-1
                                                CONST 32
                                                NE
                                                JIF .loop_7_start ;relative depth = 0
                                            .loop_7_end:
                                            CONST 1060
                                            LOCAL_GET $2
                                            CONST 40
                                            SUB
                                            LOCAL_TEE $-1
                                            CONST -8
                                            LOCAL_GET $1
                                            SUB
                                            CONST 7
                                            AND
                                            LOCAL_TEE $0
                                            SUB
                                            LOCAL_TEE $4
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            CONST 1072
                                            LOCAL_GET $0
                                            LOCAL_GET $1
                                            ADD
                                            LOCAL_TEE $0
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_GET $0
                                            LOCAL_GET $4
                                            CONST 1
                                            OR
                                            CONST 4
                                            ADD
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                            LOCAL_GET $-1
                                            LOCAL_GET $1
                                            ADD
                                            CONST 40
                                            CONST 4
                                            ADD
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                            CONST 1076
                                            CONST 1536
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            JMP .block_5_end ;relative depth = 4
                                        .block_25_end:
                                        LOCAL_GET $1
                                        LOCAL_GET $3
                                        LE_U
                                        JIF .block_6_end ;relative depth = 2
                                        LOCAL_GET $0
                                        LOCAL_GET $3
                                        GT_U
                                        JIF .block_6_end ;relative depth = 2
                                        LOCAL_GET $-1
                                        CONST 12
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                        CONST 8
                                        AND
                                        JIF .block_6_end ;relative depth = 2
                                        LOCAL_GET $-1
                                        LOCAL_GET $2
                                        LOCAL_GET $4
                                        ADD
                                        CONST 4
                                        ADD
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                        CONST 1072
                                        LOCAL_GET $3
                                        CONST -8
                                        LOCAL_GET $3
                                        SUB
                                        CONST 7
                                        AND
                                        LOCAL_TEE $-1
                                        ADD
                                        LOCAL_TEE $0
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        CONST 1060
                                        CONST 1060
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_GET $2
                                        ADD
                                        LOCAL_TEE $1
                                        LOCAL_GET $-1
                                        SUB
                                        LOCAL_TEE $-1
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_GET $0
                                        LOCAL_GET $-1
                                        CONST 1
                                        OR
                                        CONST 4
                                        ADD
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                        LOCAL_GET $1
                                        LOCAL_GET $3
                                        ADD
                                        CONST 40
                                        CONST 4
                                        ADD
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                        CONST 1076
                                        CONST 1536
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        JMP .block_5_end ;relative depth = 3
                                    .block_8_end:
                                    CONST 0
                                    LOCAL_SET $-1
                                    JMP .block_1_end ;relative depth = 6
                                .block_7_end:
                                CONST 0
                                LOCAL_SET $-1
                                JMP .block_2_end ;relative depth = 4
                            .block_6_end:
                            CONST 1064
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $1
                            GT_U
                            JZ .if_30_else ;; label = @7
                                CONST 1064
                                LOCAL_GET $1
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            .if_30_else:
                            .if_30_end:
                            LOCAL_GET $1
                            LOCAL_GET $2
                            ADD
                            LOCAL_SET $4
                            CONST 1496
                            LOCAL_SET $-1
                            .block_26_start: ;; label = @7
                                .loop_8_start: ;; label = @8
                                    LOCAL_GET $4
                                    LOCAL_GET $-1
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    LOCAL_TEE $0
                                    NE
                                    JZ .if_31_else ;; label = @9
                                        LOCAL_GET $-1
                                        CONST 8
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                        LOCAL_TEE $-1
                                        JIF .loop_8_start ;relative depth = 1
                                        JMP .block_26_end ;relative depth = 2
                                    .if_31_else:
                                    .if_31_end:
                                .loop_8_end:
                                LOCAL_GET $-1
                                CONST 12
                                ADD
                                LOAD8 ; memarg = MemArg { align: 0, max_align: 0, offset: 12, memory: 0 }
                                CONST 8
                                AND
                                CONST 0
                                EQ
                                JIF .block_3_end ;relative depth = 3
                            .block_26_end:
                            CONST 1496
                            LOCAL_SET $-1
                            .loop_9_start: ;; label = @7
                                .block_27_start: ;; label = @8
                                    LOCAL_GET $-1
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    LOCAL_TEE $0
                                    LOCAL_GET $3
                                    LE_U
                                    JZ .if_32_else ;; label = @9
                                        LOCAL_GET $3
                                        LOCAL_GET $0
                                        LOCAL_GET $-1
                                        CONST 4
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                        ADD
                                        LOCAL_TEE $4
                                        LT_U
                                        JIF .block_27_end ;relative depth = 1
                                    .if_32_else:
                                    .if_32_end:
                                    LOCAL_GET $-1
                                    CONST 8
                                    ADD
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                    LOCAL_SET $-1
                                    JMP .loop_9_start ;relative depth = 1
                                .block_27_end:
                            .loop_9_end:
                            CONST 1060
                            LOCAL_GET $2
                            CONST 40
                            SUB
                            LOCAL_TEE $-1
                            CONST -8
                            LOCAL_GET $1
                            SUB
                            CONST 7
                            AND
                            LOCAL_TEE $0
                            SUB
                            LOCAL_TEE $6
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            CONST 1072
                            LOCAL_GET $0
                            LOCAL_GET $1
                            ADD
                            LOCAL_TEE $0
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $0
                            LOCAL_GET $6
                            CONST 1
                            OR
                            CONST 4
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            LOCAL_GET $-1
                            LOCAL_GET $1
                            ADD
                            CONST 40
                            CONST 4
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            CONST 1076
                            CONST 1536
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $3
                            LOCAL_GET $4
                            CONST 39
                            LOCAL_GET $4
                            SUB
                            CONST 7
                            AND
                            ADD
                            CONST 47
                            SUB
                            LOCAL_TEE $-1
                            LOCAL_GET $-1
                            LOCAL_GET $3
                            CONST 16
                            ADD
                            LT_U
                            CALL @select
                            LOCAL_TEE $0
                            CONST 27
                            CONST 4
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            CONST 1504
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_SET $5
                            LOCAL_GET $0
                            CONST 1508
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_SET $-1
                            LOCAL_GET $5
                            CONST 16
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                            LOCAL_GET $0
                            LOCAL_GET $-1
                            CONST 20
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                            CONST 1496
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_SET $5
                            LOCAL_GET $0
                            CONST 1500
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_SET $-1
                            LOCAL_GET $5
                            CONST 8
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                            LOCAL_GET $0
                            LOCAL_GET $-1
                            CONST 12
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                            CONST 1504
                            LOCAL_GET $0
                            CONST 8
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            CONST 1500
                            LOCAL_GET $2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            CONST 1496
                            LOCAL_GET $1
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            CONST 1508
                            CONST 0
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $0
                            CONST 24
                            ADD
                            LOCAL_SET $-1
                            .loop_10_start: ;; label = @7
                                LOCAL_GET $-1
                                CONST 7
                                CONST 4
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                LOCAL_GET $-1
                                CONST 8
                                ADD
                                LOCAL_SET $1
                                LOCAL_GET $-1
                                CONST 4
                                ADD
                                LOCAL_SET $-1
                                LOCAL_GET $1
                                LOCAL_GET $4
                                LT_U
                                JIF .loop_10_start ;relative depth = 0
                            .loop_10_end:
                            LOCAL_GET $0
                            LOCAL_GET $3
                            EQ
                            JIF .block_5_end ;relative depth = 0
                            LOCAL_GET $0
                            LOCAL_GET $0
                            CONST 4
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            CONST -2
                            AND
                            CONST 4
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            LOCAL_GET $3
                            LOCAL_GET $0
                            LOCAL_GET $3
                            SUB
                            LOCAL_TEE $1
                            CONST 1
                            OR
                            CONST 4
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            LOCAL_GET $0
                            LOCAL_GET $1
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            .block_28_start: ;; label = @7
                                LOCAL_GET $1
                                CONST 255
                                LE_U
                                JZ .if_33_else ;; label = @8
                                    LOCAL_GET $1
                                    CONST -8
                                    AND
                                    CONST 1088
                                    ADD
                                    LOCAL_SET $-1
                                    .block_29_start: ;; label = @9
                                        CONST 1048
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_TEE $0
                                        CONST 1
                                        LOCAL_GET $1
                                        CONST 3
                                        SHR_U
                                        SHL
                                        LOCAL_TEE $1
                                        AND
                                        CONST 0
                                        EQ
                                        JZ .if_34_else ;; label = @10
                                            CONST 1048
                                            LOCAL_GET $0
                                            LOCAL_GET $1
                                            OR
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_GET $-1
                                            JMP .block_29_end ;relative depth = 1
                                        .if_34_else:
                                        .if_34_end:
                                        LOCAL_GET $-1
                                        CONST 8
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                    .block_29_end:
                                    LOCAL_SET $0
                                    LOCAL_GET $-1
                                    LOCAL_GET $3
                                    CONST 8
                                    ADD
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                    LOCAL_GET $0
                                    LOCAL_GET $3
                                    CONST 12
                                    ADD
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                    CONST 8
                                    LOCAL_SET $2
                                    CONST 12
                                    JMP .block_28_end ;relative depth = 1
                                .if_33_else:
                                .if_33_end:
                                CONST 31
                                LOCAL_SET $-1
                                LOCAL_GET $3
                                LOCAL_GET $1
                                CONST 16777215
                                LE_U
                                JZ .if_35_else ;; label = @8
                                    LOCAL_GET $1
                                    CONST 38
                                    LOCAL_GET $1
                                    CONST 8
                                    SHR_U
                                    CALL @i32_clz
                                    LOCAL_TEE $-1
                                    SUB
                                    SHR_U
                                    CONST 1
                                    AND
                                    LOCAL_GET $-1
                                    CONST 1
                                    SHL
                                    SUB
                                    CONST 62
                                    ADD
                                .if_35_else:
                                    LOCAL_GET $-1
                                .if_35_end:
                                LOCAL_TEE $-1
                                CONST 28
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }
                                LOCAL_GET $3
                                CONST 0
                                CONST 16
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                LOCAL_GET $3
                                CONST 0
                                CONST 20
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                LOCAL_GET $-1
                                CONST 2
                                SHL
                                CONST 1352
                                ADD
                                LOCAL_SET $0
                                .block_30_start: ;; label = @8
                                    .block_31_start: ;; label = @9
                                        CONST 1052
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_TEE $4
                                        CONST 1
                                        LOCAL_GET $-1
                                        SHL
                                        LOCAL_TEE $2
                                        AND
                                        CONST 0
                                        EQ
                                        JZ .if_36_else ;; label = @10
                                            CONST 1052
                                            LOCAL_GET $2
                                            LOCAL_GET $4
                                            OR
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            LOCAL_GET $0
                                            LOCAL_GET $3
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                            JMP .block_31_end ;relative depth = 1
                                        .if_36_else:
                                        .if_36_end:
                                        LOCAL_GET $1
                                        CONST 25
                                        LOCAL_GET $-1
                                        CONST 1
                                        SHR_U
                                        SUB
                                        CONST 0
                                        LOCAL_GET $-1
                                        CONST 31
                                        NE
                                        CALL @select
                                        SHL
                                        LOCAL_SET $-1
                                        LOCAL_GET $0
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                        LOCAL_SET $4
                                        .loop_11_start: ;; label = @10
                                            LOCAL_GET $4
                                            LOCAL_TEE $0
                                            CONST 4
                                            ADD
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                            CONST -8
                                            AND
                                            LOCAL_GET $1
                                            EQ
                                            JIF .block_30_end ;relative depth = 2
                                            LOCAL_GET $-1
                                            CONST 29
                                            SHR_U
                                            LOCAL_SET $4
                                            LOCAL_GET $-1
                                            CONST 1
                                            SHL
                                            LOCAL_SET $-1
                                            LOCAL_GET $0
                                            LOCAL_GET $4
                                            CONST 4
                                            AND
                                            ADD
                                            LOCAL_TEE $2
                                            CONST 16
                                            ADD
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                            LOCAL_TEE $4
                                            JIF .loop_11_start ;relative depth = 0
                                        .loop_11_end:
                                        LOCAL_GET $2
                                        LOCAL_GET $3
                                        CONST 16
                                        ADD
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                    .block_31_end:
                                    LOCAL_GET $3
                                    LOCAL_GET $0
                                    CONST 24
                                    ADD
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                                    LOCAL_GET $3
                                    LOCAL_TEE $0
                                    LOCAL_SET $-1
                                    CONST 12
                                    LOCAL_SET $2
                                    CONST 8
                                    JMP .block_28_end ;relative depth = 1
                                .block_30_end:
                                LOCAL_GET $0
                                CONST 8
                                ADD
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                LOCAL_TEE $-1
                                LOCAL_GET $3
                                CONST 12
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                LOCAL_GET $0
                                LOCAL_GET $3
                                CONST 8
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                LOCAL_GET $3
                                LOCAL_GET $-1
                                CONST 8
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                CONST 0
                                LOCAL_SET $-1
                                CONST 12
                                LOCAL_SET $2
                                CONST 24
                            .block_28_end:
                            LOCAL_SET $1
                            LOCAL_GET $2
                            LOCAL_GET $3
                            ADD
                            LOCAL_GET $0
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $1
                            LOCAL_GET $3
                            ADD
                            LOCAL_GET $-1
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        .block_5_end:
                        CONST 1060
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_TEE $-1
                        LOCAL_GET $7
                        LE_U
                        JIF .block_4_end ;relative depth = 0
                        CONST 1060
                        LOCAL_GET $-1
                        LOCAL_GET $7
                        SUB
                        LOCAL_TEE $0
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        CONST 1072
                        CONST 1072
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_TEE $-1
                        LOCAL_GET $7
                        ADD
                        LOCAL_TEE $1
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $1
                        LOCAL_GET $0
                        CONST 1
                        OR
                        CONST 4
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                        LOCAL_GET $-1
                        LOCAL_GET $7
                        CONST 3
                        OR
                        CONST 4
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                        LOCAL_GET $-1
                        CONST 8
                        ADD
                        LOCAL_SET $-1
                        JMP .block_0_end ;relative depth = 4
                    .block_4_end:
                    CONST 1044
                    CONST 48
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    CONST 0
                    LOCAL_SET $-1
                    JMP .block_0_end ;relative depth = 3
                .block_3_end:
                LOCAL_GET $-1
                LOCAL_GET $1
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                LOCAL_GET $-1
                LOCAL_GET $-1
                CONST 4
                ADD
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                LOCAL_GET $2
                ADD
                CONST 4
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                LOCAL_GET $1
                CONST -8
                LOCAL_GET $1
                SUB
                CONST 7
                AND
                ADD
                LOCAL_TEE $5
                LOCAL_GET $7
                CONST 3
                OR
                CONST 4
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                LOCAL_GET $0
                CONST -8
                LOCAL_GET $0
                SUB
                CONST 7
                AND
                ADD
                LOCAL_TEE $2
                LOCAL_GET $5
                LOCAL_GET $7
                ADD
                LOCAL_TEE $3
                SUB
                LOCAL_SET $6
                .block_32_start: ;; label = @4
                    CONST 1072
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    LOCAL_GET $2
                    EQ
                    JZ .if_37_else ;; label = @5
                        CONST 1072
                        LOCAL_GET $3
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        CONST 1060
                        CONST 1060
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $6
                        ADD
                        LOCAL_TEE $-1
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $3
                        LOCAL_GET $-1
                        CONST 1
                        OR
                        CONST 4
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                        JMP .block_32_end ;relative depth = 1
                    .if_37_else:
                    .if_37_end:
                    CONST 1068
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    LOCAL_GET $2
                    EQ
                    JZ .if_38_else ;; label = @5
                        CONST 1068
                        LOCAL_GET $3
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        CONST 1056
                        CONST 1056
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $6
                        ADD
                        LOCAL_TEE $-1
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $3
                        LOCAL_GET $-1
                        CONST 1
                        OR
                        CONST 4
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                        LOCAL_GET $-1
                        LOCAL_GET $3
                        ADD
                        LOCAL_GET $-1
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        JMP .block_32_end ;relative depth = 1
                    .if_38_else:
                    .if_38_end:
                    LOCAL_GET $2
                    CONST 4
                    ADD
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    LOCAL_TEE $-1
                    CONST 3
                    AND
                    CONST 1
                    EQ
                    JZ .if_39_else ;; label = @5
                        LOCAL_GET $-1
                        CONST -8
                        AND
                        LOCAL_SET $8
                        LOCAL_GET $2
                        CONST 12
                        ADD
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                        LOCAL_SET $1
                        .block_33_start: ;; label = @6
                            LOCAL_GET $-1
                            CONST 255
                            LE_U
                            JZ .if_40_else ;; label = @7
                                LOCAL_GET $2
                                CONST 8
                                ADD
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                LOCAL_TEE $0
                                LOCAL_GET $1
                                EQ
                                JZ .if_41_else ;; label = @8
                                    CONST 1048
                                    CONST 1048
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    CONST -2
                                    LOCAL_GET $-1
                                    CONST 3
                                    SHR_U
                                    CALL @func_8
                                    AND
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    JMP .block_33_end ;relative depth = 2
                                .if_41_else:
                                .if_41_end:
                                LOCAL_GET $0
                                LOCAL_GET $1
                                CONST 12
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                LOCAL_GET $1
                                LOCAL_GET $0
                                CONST 8
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                JMP .block_33_end ;relative depth = 1
                            .if_40_else:
                            .if_40_end:
                            LOCAL_GET $2
                            CONST 24
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                            LOCAL_SET $7
                            .block_34_start: ;; label = @7
                                LOCAL_GET $1
                                LOCAL_GET $2
                                NE
                                JZ .if_42_else ;; label = @8
                                    LOCAL_GET $2
                                    CONST 8
                                    ADD
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                    LOCAL_TEE $-1
                                    LOCAL_GET $1
                                    CONST 12
                                    ADD
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                                    LOCAL_GET $1
                                    LOCAL_GET $-1
                                    CONST 8
                                    ADD
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                                    JMP .block_34_end ;relative depth = 1
                                .if_42_else:
                                .if_42_end:
                                .block_35_start: ;; label = @8
                                    LOCAL_GET $2
                                    CONST 20
                                    ADD
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                    LOCAL_TEE $-1
                                    JZ .if_43_else ;; label = @9
                                        LOCAL_GET $2
                                        CONST 20
                                        ADD
                                    .if_43_else:
                                        LOCAL_GET $2
                                        CONST 16
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                        LOCAL_TEE $-1
                                        CONST 0
                                        EQ
                                        JIF .block_35_end ;relative depth = 1
                                        LOCAL_GET $2
                                        CONST 16
                                        ADD
                                    .if_43_end:
                                    LOCAL_SET $0
                                    .loop_12_start: ;; label = @9
                                        LOCAL_GET $0
                                        LOCAL_SET $4
                                        LOCAL_GET $-1
                                        LOCAL_TEE $1
                                        CONST 20
                                        ADD
                                        LOCAL_SET $0
                                        LOCAL_GET $-1
                                        CONST 20
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                        LOCAL_TEE $-1
                                        JIF .loop_12_start ;relative depth = 0
                                        LOCAL_GET $1
                                        CONST 16
                                        ADD
                                        LOCAL_SET $0
                                        LOCAL_GET $1
                                        CONST 16
                                        ADD
                                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                        LOCAL_TEE $-1
                                        JIF .loop_12_start ;relative depth = 0
                                    .loop_12_end:
                                    LOCAL_GET $4
                                    CONST 0
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    JMP .block_34_end ;relative depth = 1
                                .block_35_end:
                                CONST 0
                                LOCAL_SET $1
                            .block_34_end:
                            LOCAL_GET $7
                            CONST 0
                            EQ
                            JIF .block_33_end ;relative depth = 0
                            .block_36_start: ;; label = @7
                                LOCAL_GET $2
                                CONST 28
                                ADD
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }
                                LOCAL_TEE $-1
                                CONST 2
                                SHL
                                CONST 1352
                                ADD
                                LOCAL_TEE $0
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                LOCAL_GET $2
                                EQ
                                JZ .if_44_else ;; label = @8
                                    LOCAL_GET $0
                                    LOCAL_GET $1
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    LOCAL_GET $1
                                    JIF .block_36_end ;relative depth = 1
                                    CONST 1052
                                    CONST 1052
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    CONST -2
                                    LOCAL_GET $-1
                                    CALL @func_8
                                    AND
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                    JMP .block_33_end ;relative depth = 2
                                .if_44_else:
                                .if_44_end:
                                .block_37_start: ;; label = @8
                                    LOCAL_GET $2
                                    LOCAL_GET $7
                                    CONST 16
                                    ADD
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                    EQ
                                    JZ .if_45_else ;; label = @9
                                        LOCAL_GET $7
                                        LOCAL_GET $1
                                        CONST 16
                                        ADD
                                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                        JMP .block_37_end ;relative depth = 1
                                    .if_45_else:
                                    .if_45_end:
                                    LOCAL_GET $7
                                    LOCAL_GET $1
                                    CONST 20
                                    ADD
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                                .block_37_end:
                                LOCAL_GET $1
                                CONST 0
                                EQ
                                JIF .block_33_end ;relative depth = 1
                            .block_36_end:
                            LOCAL_GET $1
                            LOCAL_GET $7
                            CONST 24
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                            LOCAL_GET $2
                            CONST 16
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                            LOCAL_TEE $-1
                            JZ .if_46_else ;; label = @7
                                LOCAL_GET $1
                                LOCAL_GET $-1
                                CONST 16
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                LOCAL_GET $-1
                                LOCAL_GET $1
                                CONST 24
                                ADD
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                            .if_46_else:
                            .if_46_end:
                            LOCAL_GET $2
                            CONST 20
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                            LOCAL_TEE $-1
                            CONST 0
                            EQ
                            JIF .block_33_end ;relative depth = 0
                            LOCAL_GET $1
                            LOCAL_GET $-1
                            CONST 20
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                            LOCAL_GET $-1
                            LOCAL_GET $1
                            CONST 24
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                        .block_33_end:
                        LOCAL_GET $6
                        LOCAL_GET $8
                        ADD
                        LOCAL_SET $6
                        LOCAL_GET $2
                        LOCAL_GET $8
                        ADD
                        LOCAL_TEE $2
                        CONST 4
                        ADD
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    .if_39_else:
                        LOCAL_GET $-1
                    .if_39_end:
                    LOCAL_SET $-1
                    LOCAL_GET $2
                    LOCAL_GET $-1
                    CONST -2
                    AND
                    CONST 4
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    LOCAL_GET $3
                    LOCAL_GET $6
                    CONST 1
                    OR
                    CONST 4
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    LOCAL_GET $3
                    LOCAL_GET $6
                    ADD
                    LOCAL_GET $6
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    LOCAL_GET $6
                    CONST 255
                    LE_U
                    JZ .if_47_else ;; label = @5
                        LOCAL_GET $6
                        CONST -8
                        AND
                        CONST 1088
                        ADD
                        LOCAL_SET $-1
                        .block_38_start: ;; label = @6
                            CONST 1048
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_TEE $0
                            CONST 1
                            LOCAL_GET $6
                            CONST 3
                            SHR_U
                            SHL
                            LOCAL_TEE $1
                            AND
                            CONST 0
                            EQ
                            JZ .if_48_else ;; label = @7
                                CONST 1048
                                LOCAL_GET $0
                                LOCAL_GET $1
                                OR
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                LOCAL_GET $-1
                                JMP .block_38_end ;relative depth = 1
                            .if_48_else:
                            .if_48_end:
                            LOCAL_GET $-1
                            CONST 8
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                        .block_38_end:
                        LOCAL_SET $0
                        LOCAL_GET $-1
                        LOCAL_GET $3
                        CONST 8
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                        LOCAL_GET $0
                        LOCAL_GET $3
                        CONST 12
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                        LOCAL_GET $3
                        LOCAL_GET $-1
                        CONST 12
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                        LOCAL_GET $3
                        LOCAL_GET $0
                        CONST 8
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                        JMP .block_32_end ;relative depth = 1
                    .if_47_else:
                    .if_47_end:
                    CONST 31
                    LOCAL_SET $1
                    LOCAL_GET $3
                    LOCAL_GET $6
                    CONST 16777215
                    LE_U
                    JZ .if_49_else ;; label = @5
                        LOCAL_GET $6
                        CONST 38
                        LOCAL_GET $6
                        CONST 8
                        SHR_U
                        CALL @i32_clz
                        LOCAL_TEE $-1
                        SUB
                        SHR_U
                        CONST 1
                        AND
                        LOCAL_GET $-1
                        CONST 1
                        SHL
                        SUB
                        CONST 62
                        ADD
                    .if_49_else:
                        LOCAL_GET $1
                    .if_49_end:
                    LOCAL_TEE $1
                    CONST 28
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }
                    LOCAL_GET $3
                    CONST 0
                    CONST 16
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                    LOCAL_GET $3
                    CONST 0
                    CONST 20
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                    LOCAL_GET $1
                    CONST 2
                    SHL
                    CONST 1352
                    ADD
                    LOCAL_SET $-1
                    .block_39_start: ;; label = @5
                        .block_40_start: ;; label = @6
                            CONST 1052
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_TEE $0
                            CONST 1
                            LOCAL_GET $1
                            SHL
                            LOCAL_TEE $4
                            AND
                            CONST 0
                            EQ
                            JZ .if_50_else ;; label = @7
                                CONST 1052
                                LOCAL_GET $0
                                LOCAL_GET $4
                                OR
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                LOCAL_GET $-1
                                LOCAL_GET $3
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                                JMP .block_40_end ;relative depth = 1
                            .if_50_else:
                            .if_50_end:
                            LOCAL_GET $6
                            CONST 25
                            LOCAL_GET $1
                            CONST 1
                            SHR_U
                            SUB
                            CONST 0
                            LOCAL_GET $1
                            CONST 31
                            NE
                            CALL @select
                            SHL
                            LOCAL_SET $1
                            LOCAL_GET $-1
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_SET $0
                            .loop_13_start: ;; label = @7
                                LOCAL_GET $0
                                LOCAL_TEE $-1
                                CONST 4
                                ADD
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                                CONST -8
                                AND
                                LOCAL_GET $6
                                EQ
                                JIF .block_39_end ;relative depth = 2
                                LOCAL_GET $1
                                CONST 29
                                SHR_U
                                LOCAL_SET $0
                                LOCAL_GET $1
                                CONST 1
                                SHL
                                LOCAL_SET $1
                                LOCAL_GET $-1
                                LOCAL_GET $0
                                CONST 4
                                AND
                                ADD
                                LOCAL_TEE $4
                                CONST 16
                                ADD
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                                LOCAL_TEE $0
                                JIF .loop_13_start ;relative depth = 0
                            .loop_13_end:
                            LOCAL_GET $4
                            LOCAL_GET $3
                            CONST 16
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                        .block_40_end:
                        LOCAL_GET $3
                        LOCAL_GET $-1
                        CONST 24
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                        LOCAL_GET $3
                        LOCAL_GET $3
                        CONST 12
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                        LOCAL_GET $3
                        LOCAL_GET $3
                        CONST 8
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                        JMP .block_32_end ;relative depth = 1
                    .block_39_end:
                    LOCAL_GET $-1
                    CONST 8
                    ADD
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                    LOCAL_TEE $0
                    LOCAL_GET $3
                    CONST 12
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                    LOCAL_GET $-1
                    LOCAL_GET $3
                    CONST 8
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                    LOCAL_GET $3
                    CONST 0
                    CONST 24
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                    LOCAL_GET $3
                    LOCAL_GET $-1
                    CONST 12
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                    LOCAL_GET $3
                    LOCAL_GET $0
                    CONST 8
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                .block_32_end:
                LOCAL_GET $5
                CONST 8
                ADD
                LOCAL_SET $-1
                JMP .block_0_end ;relative depth = 2
            .block_2_end:
            .block_41_start: ;; label = @3
                LOCAL_GET $5
                CONST 0
                EQ
                JIF .block_41_end ;relative depth = 0
                .block_42_start: ;; label = @4
                    LOCAL_GET $4
                    CONST 28
                    ADD
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }
                    LOCAL_TEE $0
                    CONST 2
                    SHL
                    CONST 1352
                    ADD
                    LOCAL_TEE $1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    LOCAL_GET $4
                    EQ
                    JZ .if_51_else ;; label = @5
                        LOCAL_GET $1
                        LOCAL_GET $-1
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $-1
                        JIF .block_42_end ;relative depth = 1
                        CONST 1052
                        CONST -2
                        LOCAL_GET $0
                        CALL @func_8
                        LOCAL_GET $6
                        AND
                        LOCAL_TEE $6
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        JMP .block_41_end ;relative depth = 2
                    .if_51_else:
                    .if_51_end:
                    .block_43_start: ;; label = @5
                        LOCAL_GET $4
                        LOCAL_GET $5
                        CONST 16
                        ADD
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                        EQ
                        JZ .if_52_else ;; label = @6
                            LOCAL_GET $5
                            LOCAL_GET $-1
                            CONST 16
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                            JMP .block_43_end ;relative depth = 1
                        .if_52_else:
                        .if_52_end:
                        LOCAL_GET $5
                        LOCAL_GET $-1
                        CONST 20
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                    .block_43_end:
                    LOCAL_GET $-1
                    CONST 0
                    EQ
                    JIF .block_41_end ;relative depth = 1
                .block_42_end:
                LOCAL_GET $-1
                LOCAL_GET $5
                CONST 24
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                LOCAL_GET $4
                CONST 16
                ADD
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                LOCAL_TEE $0
                JZ .if_53_else ;; label = @4
                    LOCAL_GET $-1
                    LOCAL_GET $0
                    CONST 16
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                    LOCAL_GET $0
                    LOCAL_GET $-1
                    CONST 24
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                .if_53_else:
                .if_53_end:
                LOCAL_GET $4
                CONST 20
                ADD
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                LOCAL_TEE $0
                CONST 0
                EQ
                JIF .block_41_end ;relative depth = 0
                LOCAL_GET $-1
                LOCAL_GET $0
                CONST 20
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                LOCAL_GET $0
                LOCAL_GET $-1
                CONST 24
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
            .block_41_end:
            .block_44_start: ;; label = @3
                LOCAL_GET $3
                CONST 15
                LE_U
                JZ .if_54_else ;; label = @4
                    LOCAL_GET $4
                    LOCAL_GET $3
                    LOCAL_GET $7
                    ADD
                    LOCAL_TEE $-1
                    CONST 3
                    OR
                    CONST 4
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    LOCAL_GET $-1
                    LOCAL_GET $4
                    ADD
                    LOCAL_TEE $-1
                    LOCAL_GET $-1
                    CONST 4
                    ADD
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    CONST 1
                    OR
                    CONST 4
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                    JMP .block_44_end ;relative depth = 1
                .if_54_else:
                .if_54_end:
                LOCAL_GET $4
                LOCAL_GET $7
                CONST 3
                OR
                CONST 4
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                LOCAL_GET $4
                LOCAL_GET $7
                ADD
                LOCAL_TEE $2
                LOCAL_GET $3
                CONST 1
                OR
                CONST 4
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                LOCAL_GET $2
                LOCAL_GET $3
                ADD
                LOCAL_GET $3
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                LOCAL_GET $3
                CONST 255
                LE_U
                JZ .if_55_else ;; label = @4
                    LOCAL_GET $3
                    CONST -8
                    AND
                    CONST 1088
                    ADD
                    LOCAL_SET $-1
                    .block_45_start: ;; label = @5
                        CONST 1048
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_TEE $0
                        CONST 1
                        LOCAL_GET $3
                        CONST 3
                        SHR_U
                        SHL
                        LOCAL_TEE $1
                        AND
                        CONST 0
                        EQ
                        JZ .if_56_else ;; label = @6
                            CONST 1048
                            LOCAL_GET $0
                            LOCAL_GET $1
                            OR
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $-1
                            JMP .block_45_end ;relative depth = 1
                        .if_56_else:
                        .if_56_end:
                        LOCAL_GET $-1
                        CONST 8
                        ADD
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                    .block_45_end:
                    LOCAL_SET $0
                    LOCAL_GET $-1
                    LOCAL_GET $2
                    CONST 8
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                    LOCAL_GET $0
                    LOCAL_GET $2
                    CONST 12
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                    LOCAL_GET $2
                    LOCAL_GET $-1
                    CONST 12
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                    LOCAL_GET $2
                    LOCAL_GET $0
                    CONST 8
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                    JMP .block_44_end ;relative depth = 1
                .if_55_else:
                .if_55_end:
                CONST 31
                LOCAL_SET $-1
                LOCAL_GET $2
                LOCAL_GET $3
                CONST 16777215
                LE_U
                JZ .if_57_else ;; label = @4
                    LOCAL_GET $3
                    CONST 38
                    LOCAL_GET $3
                    CONST 8
                    SHR_U
                    CALL @i32_clz
                    LOCAL_TEE $-1
                    SUB
                    SHR_U
                    CONST 1
                    AND
                    LOCAL_GET $-1
                    CONST 1
                    SHL
                    SUB
                    CONST 62
                    ADD
                .if_57_else:
                    LOCAL_GET $-1
                .if_57_end:
                LOCAL_TEE $-1
                CONST 28
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }
                LOCAL_GET $2
                CONST 0
                CONST 16
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                LOCAL_GET $2
                CONST 0
                CONST 20
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                LOCAL_GET $-1
                CONST 2
                SHL
                CONST 1352
                ADD
                LOCAL_SET $0
                .block_46_start: ;; label = @4
                    .block_47_start: ;; label = @5
                        LOCAL_GET $6
                        CONST 1
                        LOCAL_GET $-1
                        SHL
                        LOCAL_TEE $1
                        AND
                        CONST 0
                        EQ
                        JZ .if_58_else ;; label = @6
                            CONST 1052
                            LOCAL_GET $1
                            LOCAL_GET $6
                            OR
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $0
                            LOCAL_GET $2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                            LOCAL_GET $2
                            LOCAL_GET $0
                            CONST 24
                            ADD
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                            JMP .block_47_end ;relative depth = 1
                        .if_58_else:
                        .if_58_end:
                        LOCAL_GET $3
                        CONST 25
                        LOCAL_GET $-1
                        CONST 1
                        SHR_U
                        SUB
                        CONST 0
                        LOCAL_GET $-1
                        CONST 31
                        NE
                        CALL @select
                        SHL
                        LOCAL_SET $-1
                        LOCAL_GET $0
                        LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_SET $0
                        .loop_14_start: ;; label = @6
                            LOCAL_GET $0
                            LOCAL_TEE $1
                            CONST 4
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                            CONST -8
                            AND
                            LOCAL_GET $3
                            EQ
                            JIF .block_46_end ;relative depth = 2
                            LOCAL_GET $-1
                            CONST 29
                            SHR_U
                            LOCAL_SET $0
                            LOCAL_GET $-1
                            CONST 1
                            SHL
                            LOCAL_SET $-1
                            LOCAL_GET $1
                            LOCAL_GET $0
                            CONST 4
                            AND
                            ADD
                            LOCAL_TEE $6
                            CONST 16
                            ADD
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                            LOCAL_TEE $0
                            JIF .loop_14_start ;relative depth = 0
                        .loop_14_end:
                        LOCAL_GET $6
                        LOCAL_GET $2
                        CONST 16
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                        LOCAL_GET $2
                        LOCAL_GET $1
                        CONST 24
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                    .block_47_end:
                    LOCAL_GET $2
                    LOCAL_GET $2
                    CONST 12
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                    LOCAL_GET $2
                    LOCAL_GET $2
                    CONST 8
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                    JMP .block_44_end ;relative depth = 1
                .block_46_end:
                LOCAL_GET $1
                CONST 8
                ADD
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                LOCAL_TEE $-1
                LOCAL_GET $2
                CONST 12
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                LOCAL_GET $1
                LOCAL_GET $2
                CONST 8
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                LOCAL_GET $2
                CONST 0
                CONST 24
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
                LOCAL_GET $2
                LOCAL_GET $1
                CONST 12
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                LOCAL_GET $2
                LOCAL_GET $-1
                CONST 8
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
            .block_44_end:
            LOCAL_GET $4
            CONST 8
            ADD
            LOCAL_SET $-1
            JMP .block_0_end ;relative depth = 1
        .block_1_end:
        .block_48_start: ;; label = @2
            LOCAL_GET $8
            CONST 0
            EQ
            JIF .block_48_end ;relative depth = 0
            .block_49_start: ;; label = @3
                LOCAL_GET $1
                CONST 28
                ADD
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 28, memory: 0 }
                LOCAL_TEE $0
                CONST 2
                SHL
                CONST 1352
                ADD
                LOCAL_TEE $4
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                LOCAL_GET $1
                EQ
                JZ .if_59_else ;; label = @4
                    LOCAL_GET $4
                    LOCAL_GET $-1
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    LOCAL_GET $-1
                    JIF .block_49_end ;relative depth = 1
                    CONST 1052
                    CONST -2
                    LOCAL_GET $0
                    CALL @func_8
                    LOCAL_GET $10
                    AND
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                    JMP .block_48_end ;relative depth = 2
                .if_59_else:
                .if_59_end:
                .block_50_start: ;; label = @4
                    LOCAL_GET $1
                    LOCAL_GET $8
                    CONST 16
                    ADD
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                    EQ
                    JZ .if_60_else ;; label = @5
                        LOCAL_GET $8
                        LOCAL_GET $-1
                        CONST 16
                        ADD
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                        JMP .block_50_end ;relative depth = 1
                    .if_60_else:
                    .if_60_end:
                    LOCAL_GET $8
                    LOCAL_GET $-1
                    CONST 20
                    ADD
                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
                .block_50_end:
                LOCAL_GET $-1
                CONST 0
                EQ
                JIF .block_48_end ;relative depth = 1
            .block_49_end:
            LOCAL_GET $-1
            LOCAL_GET $8
            CONST 24
            ADD
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
            LOCAL_GET $1
            CONST 16
            ADD
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
            LOCAL_TEE $0
            JZ .if_61_else ;; label = @3
                LOCAL_GET $-1
                LOCAL_GET $0
                CONST 16
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 16, memory: 0 }
                LOCAL_GET $0
                LOCAL_GET $-1
                CONST 24
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
            .if_61_else:
            .if_61_end:
            LOCAL_GET $1
            CONST 20
            ADD
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
            LOCAL_TEE $0
            CONST 0
            EQ
            JIF .block_48_end ;relative depth = 0
            LOCAL_GET $-1
            LOCAL_GET $0
            CONST 20
            ADD
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 20, memory: 0 }
            LOCAL_GET $0
            LOCAL_GET $-1
            CONST 24
            ADD
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 24, memory: 0 }
        .block_48_end:
        .block_51_start: ;; label = @2
            LOCAL_GET $3
            CONST 15
            LE_U
            JZ .if_62_else ;; label = @3
                LOCAL_GET $1
                LOCAL_GET $3
                LOCAL_GET $7
                ADD
                LOCAL_TEE $-1
                CONST 3
                OR
                CONST 4
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                LOCAL_GET $-1
                LOCAL_GET $1
                ADD
                LOCAL_TEE $-1
                LOCAL_GET $-1
                CONST 4
                ADD
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                CONST 1
                OR
                CONST 4
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
                JMP .block_51_end ;relative depth = 1
            .if_62_else:
            .if_62_end:
            LOCAL_GET $1
            LOCAL_GET $7
            CONST 3
            OR
            CONST 4
            ADD
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
            LOCAL_GET $1
            LOCAL_GET $7
            ADD
            LOCAL_TEE $4
            LOCAL_GET $3
            CONST 1
            OR
            CONST 4
            ADD
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 4, memory: 0 }
            LOCAL_GET $3
            LOCAL_GET $4
            ADD
            LOCAL_GET $3
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
            LOCAL_GET $5
            JZ .if_63_else ;; label = @3
                LOCAL_GET $5
                CONST -8
                AND
                CONST 1088
                ADD
                LOCAL_SET $-1
                CONST 1068
                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                LOCAL_SET $0
                .block_52_start: ;; label = @4
                    CONST 1
                    LOCAL_GET $5
                    CONST 3
                    SHR_U
                    SHL
                    LOCAL_TEE $6
                    LOCAL_GET $2
                    AND
                    CONST 0
                    EQ
                    JZ .if_64_else ;; label = @5
                        CONST 1048
                        LOCAL_GET $2
                        LOCAL_GET $6
                        OR
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
                        LOCAL_GET $-1
                        JMP .block_52_end ;relative depth = 1
                    .if_64_else:
                    .if_64_end:
                    LOCAL_GET $-1
                    CONST 8
                    ADD
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                .block_52_end:
                LOCAL_SET $2
                LOCAL_GET $-1
                LOCAL_GET $0
                CONST 8
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
                LOCAL_GET $2
                LOCAL_GET $0
                CONST 12
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                LOCAL_GET $0
                LOCAL_GET $-1
                CONST 12
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 12, memory: 0 }
                LOCAL_GET $0
                LOCAL_GET $2
                CONST 8
                ADD
                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 8, memory: 0 }
            .if_63_else:
            .if_63_end:
            CONST 1068
            LOCAL_GET $4
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
            CONST 1056
            LOCAL_GET $3
            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
        .block_51_end:
        LOCAL_GET $1
        CONST 8
        ADD
        LOCAL_SET $-1
    .block_0_end:
    LOCAL_GET $9
    CONST 16
    ADD
    STORE32 @global_0
    LOCAL_GET $-1
    LOCAL_SET $-1
    SEEK_SP -11
    RET
    LOCAL_SET $-1
    SEEK_SP -11
    RET
@func_4:
    SEEK_SP 2
    CONST 1040
    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
    LOCAL_TEE $0
    LOCAL_GET $-1
    CONST 7
    ADD
    CONST -8
    AND
    LOCAL_TEE $1
    ADD
    LOCAL_SET $-1
    .block_0_start: ;; label = @1
        LOCAL_GET $1
        CONST 0
        LOCAL_GET $-1
        LOCAL_GET $0
        LE_U
        CALL @select
        CONST 0
        EQ
        JZ .if_0_else ;; label = @2
            LOCAL_GET $-1
            CONST 258; memory.size
            CONST 16
            SHL
            LE_U
            JIF .block_0_end ;relative depth = 1
        .if_0_else:
        .if_0_end:
        CONST 1044
        CONST 48
        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
        CONST -1
        LOCAL_SET $-1
        SEEK_SP -2
        RET
    .block_0_end:
    CONST 1040
    LOCAL_GET $-1
    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }
    LOCAL_GET $0
    LOCAL_SET $-1
    SEEK_SP -2
    RET
    LOCAL_SET $-1
    SEEK_SP -2
    RET
@func_5:
    LOCAL_GET $-1
    STORE32 @global_0
    SEEK_SP -1
    RET
@func_6:
    SEEK_SP 1
    LOAD32 @global_0
    LOCAL_SET $-0
    SEEK_SP 0
    RET
    LOCAL_SET $-0
    SEEK_SP 0
    RET
@func_7:
    LOCAL_GET $-1
    JZ .if_0_else ;; label = @1
        CONST 31
        LOCAL_GET $-1
        CONST 1
        SUB
        LOCAL_GET $-1
        XOR
        CALL @i32_clz
        SUB
        LOCAL_SET $-1
        SEEK_SP 0
        RET
    .if_0_else:
    .if_0_end:
    CONST 32
    LOCAL_SET $-1
    SEEK_SP 0
    RET
    LOCAL_SET $-1
    SEEK_SP 0
    RET
@func_8:
    SEEK_SP 1
    CONST -1
    LOCAL_GET $-1
    CONST 31
    AND
    LOCAL_TEE $0
    SHR_U
    LOCAL_GET $-2
    AND
    LOCAL_GET $0
    SHL
    CONST -1
    CONST 0
    LOCAL_GET $-1
    SUB
    CONST 31
    AND
    LOCAL_TEE $-1
    SHL
    LOCAL_GET $-2
    AND
    LOCAL_GET $-1
    SHR_U
    OR
    LOCAL_SET $-2
    SEEK_SP -2
    RET
    LOCAL_SET $-2
    SEEK_SP -2
    RET


!DATA:
@dummy_0:
    u8[1024]= 0

@data_0:
    u8[13]= 72 101 108 108 111 44 32 87 111 114 108 100 33

@dummy_1:
    u8[3]= 0

@data_1:
    u8[3]= 16 6 1

@global_0:
    u32[1]= 67088

@global_1:
    u32[1]= 67088

@global_2:
    u32[1]= 0

@global_3:
    u32[1]= 0

@global_4:
    u32[1]= 0

@dummy_2:
    u8[16907245]= 0

