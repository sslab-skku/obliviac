 @select:
    ; select(condition, first, second) -> result
    ; if condition is non-zero, 
    ; return first, 
    ; otherwise return second
    LOCAL_GET $-1  ; condition
    JZ .select_false
        LOCAL_GET $-3
        JMP .select_end
    .select_false:
        LOCAL_GET $-2
    .select_end:
    LOCAL_SET $-3
    ; SEEK_SP -2
    RET

@entry:
    CONST 0 ; local allocation
    CONST 0 ; local allocation
    CONST 0 ; local allocation
    CONST 0 ; local allocation
    LOCAL_GET $-1
    CONST 0
    LOCAL_GET $-1
    CONST 0
    GT_S
    CALL @select
    SEEK_SP -2 ; Adjust stack return
    LOCAL_SET $-1
    CONST -1
    LOCAL_SET $0
    .loop_0_start: ; label = @1
        LOCAL_GET $-1
        JZ .if_0_else ; label = @2
            LOCAL_GET $-1
            CONST 1
            SUB
            LOCAL_SET $-1
            CONST 0
            LOCAL_SET $0
            CONST 256
            LOCAL_SET $1
            CONST 1000
            LOCAL_SET $2
            .loop_1_start: ; label = @3
                LOCAL_GET $2
                JZ .if_1_else ; label = @4
                    LOCAL_GET $1
                    LOAD32
                    LOCAL_TEE $3
                    LOCAL_GET $0
                    LOCAL_GET $0
                    LOCAL_GET $3
                    LT_S
                    CALL @select
                    SEEK_SP -2 ; Adjust stack after select
                    LOCAL_SET $0
                    LOCAL_GET $1
                    CONST 4
                    ADD
                    LOCAL_SET $1
                    LOCAL_GET $2
                    CONST 1
                    SUB
                    LOCAL_SET $2
                    JMP .loop_1_start ; relative depth = 1 entry depth = 0
                .if_1_else: ; label = @3 entry depth = 0
                .if_1_end: ; label = @3 entry depth = 0
            .loop_1_end: ; label = @2 entry depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0
        .if_0_else: ; label = @2 entry depth = 0
            LOCAL_GET $0
        .if_0_end: ; label = @1 entry depth = 0
    .loop_0_end: ; label = @0 entry depth = 0
    LOCAL_SET $-1
    RET
     ; Should have returned

!DATA:
@global_0:
    u32[1]= 256

@global_1:
    u32[1]= 4256

@global_2:
    u32[1]= 0
@data