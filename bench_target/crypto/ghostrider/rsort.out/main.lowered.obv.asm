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
            CONST 1                                                                                                                                                                    ; stack_depth = 1
            LOCAL_SET $1                                                                                                                                                               ; stack_depth = 0
            CONST 260                                                                                                                                                                  ; stack_depth = 1
            LOCAL_SET $4                                                                                                                                                               ; stack_depth = 0
            CONST 63                                                                                                                                                                   ; stack_depth = 1
            LOCAL_SET $3                                                                                                                                                               ; stack_depth = 0
            CONST 256                                                                                                                                                                  ; stack_depth = 1
            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                                  ; stack_depth = 1
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            .loop_1_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $3                                                                                                                                                           ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 1
                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                          ; stack_depth = 1
                    LOCAL_TEE $2                                                                                                                                                       ; stack_depth = 1
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 2
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 3
                    LOCAL_GET $2                                                                                                                                                       ; stack_depth = 4
                    LT_S                                                                                                                                                               ; stack_depth = 3
                    CALL @select                                                                                                                                                       ; stack_depth = 3
                    SEEK_SP -2 ; Adjust stack after select                                                                                                                             ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 1
                    CONST 4                                                                                                                                                            ; stack_depth = 2
                    ADD                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $3                                                                                                                                                       ; stack_depth = 1
                    CONST 1                                                                                                                                                            ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_1_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_1_else: ; label = @4 entry depth = 0                                                                                                                               ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 1
            .loop_1_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 1
            LOCAL_SET $9                                                                                                                                                               ; stack_depth = 0
            .loop_2_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $9                                                                                                                                                           ; stack_depth = 1
                LOCAL_GET $1                                                                                                                                                           ; stack_depth = 2
                DIV_S                                                                                                                                                                  ; stack_depth = 1
                CONST 0                                                                                                                                                                ; stack_depth = 2
                GT_S                                                                                                                                                                   ; stack_depth = 1
                JZ .if_2_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $1                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $4                                                                                                                                                       ; stack_depth = 0
                    CONST 64                                                                                                                                                           ; stack_depth = 1
                    LOCAL_SET $6                                                                                                                                                       ; stack_depth = 0
                    CONST 256                                                                                                                                                          ; stack_depth = 1
                    LOCAL_SET $7                                                                                                                                                       ; stack_depth = 0
                    CONST @global_0                                                                                                                                                    ; stack_depth = 1
                    LOAD32 ; global.get 0                                                                                                                                              ; stack_depth = 1
                    CONST 48                                                                                                                                                           ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $10 ; Pop value into temp local                                                                                                                          ; stack_depth = 0
                    CONST @global_0 ; Push global address                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $10 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; global.set 0                                                                                                                                             ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    CONST 256                                                                                                                                                          ; stack_depth = 2
                    SUB                                                                                                                                                                ; stack_depth = 1
                    LOCAL_TEE $3                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $10 ; Pop value into temp local                                                                                                                          ; stack_depth = 0
                    CONST @global_0 ; Push global address                                                                                                                              ; stack_depth = 1
                    LOCAL_GET $10 ; Restore Value                                                                                                                                      ; stack_depth = 2
                    STORE32 ; global.set 0                                                                                                                                             ; stack_depth = 0
                    CONST 40                                                                                                                                                           ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    LOCAL_GET $0                                                                                                                                                       ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    .loop_3_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        JZ .if_3_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 0                                                                                                                                                    ; stack_depth = 2
                            STORE8 ; memarg = MemArg { align: 0, max_align: 0, offset: 0, memory: 0 }                                                                                  ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            SUB                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $2                                                                                                                                               ; stack_depth = 0
                            JMP .loop_3_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_3_else: ; label = @6 entry depth = 0                                                                                                                       ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                        .if_3_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 1
                    .loop_3_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 1
                    LOCAL_SET $2                                                                                                                                                       ; stack_depth = 0
                    CONST 256                                                                                                                                                          ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    CONST 64                                                                                                                                                           ; stack_depth = 1
                    LOCAL_SET $8                                                                                                                                                       ; stack_depth = 0
                    CONST 64                                                                                                                                                           ; stack_depth = 1
                    LOCAL_SET $0                                                                                                                                                       ; stack_depth = 0
                    .loop_4_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        JZ .if_4_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            LOCAL_GET $4                                                                                                                                               ; stack_depth = 3
                            DIV_S                                                                                                                                                      ; stack_depth = 2
                            CONST 10                                                                                                                                                   ; stack_depth = 3
                            REM_S                                                                                                                                                      ; stack_depth = 2
                            CONST 2                                                                                                                                                    ; stack_depth = 3
                            SHL                                                                                                                                                        ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_TEE $5                                                                                                                                               ; stack_depth = 1
                            LOCAL_GET $5                                                                                                                                               ; stack_depth = 2
                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                  ; stack_depth = 2
                            CONST 1                                                                                                                                                    ; stack_depth = 3
                            ADD                                                                                                                                                        ; stack_depth = 2
                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                 ; stack_depth = 0
                            LOCAL_GET $1                                                                                                                                               ; stack_depth = 1
                            CONST 4                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $1                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            SUB                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            JMP .loop_4_start ; relative depth = 1 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_4_else: ; label = @6 entry depth = 0                                                                                                                       ; stack_depth = 0
                            CONST 0                                                                                                                                                    ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            .loop_5_start: ; label = @7                                                                                                                                ; stack_depth = 0
                                LOCAL_GET $0                                                                                                                                           ; stack_depth = 1
                                CONST 36                                                                                                                                               ; stack_depth = 2
                                EQ                                                                                                                                                     ; stack_depth = 1
                                JZ .if_5_else ; label = @8                                                                                                                             ; stack_depth = 0
                                    CONST 508                                                                                                                                          ; stack_depth = 1
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 0
                                    .loop_6_start: ; label = @9                                                                                                                        ; stack_depth = 0
                                        LOCAL_GET $6                                                                                                                                   ; stack_depth = 1
                                        CONST 0                                                                                                                                        ; stack_depth = 2
                                        LE_S                                                                                                                                           ; stack_depth = 1
                                        JZ .if_6_else ; label = @10                                                                                                                    ; stack_depth = 0
                                            .loop_7_start: ; label = @11                                                                                                               ; stack_depth = 0
                                                LOCAL_GET $8                                                                                                                           ; stack_depth = 1
                                                JZ .if_7_else ; label = @12                                                                                                            ; stack_depth = 0
                                                    LOCAL_GET $7                                                                                                                       ; stack_depth = 1
                                                    LOCAL_GET $3                                                                                                                       ; stack_depth = 2
                                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                          ; stack_depth = 2
                                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                         ; stack_depth = 0
                                                    LOCAL_GET $7                                                                                                                       ; stack_depth = 1
                                                    CONST 4                                                                                                                            ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOCAL_SET $7                                                                                                                       ; stack_depth = 0
                                                    LOCAL_GET $3                                                                                                                       ; stack_depth = 1
                                                    CONST 4                                                                                                                            ; stack_depth = 2
                                                    ADD                                                                                                                                ; stack_depth = 1
                                                    LOCAL_SET $3                                                                                                                       ; stack_depth = 0
                                                    LOCAL_GET $8                                                                                                                       ; stack_depth = 1
                                                    CONST 1                                                                                                                            ; stack_depth = 2
                                                    SUB                                                                                                                                ; stack_depth = 1
                                                    LOCAL_SET $8                                                                                                                       ; stack_depth = 0
                                                    JMP .loop_7_start ; relative depth = 1 entry depth = 0                                                                             ; stack_depth = 0
                                                .if_7_else: ; label = @11 entry depth = 0                                                                                              ; stack_depth = 0
                                                .if_7_end: ; label = @11 entry depth = 0                                                                                               ; stack_depth = 0
                                            .loop_7_end: ; label = @10 entry depth = 0                                                                                                 ; stack_depth = 0
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 1
                                            CONST 48                                                                                                                                   ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $10 ; Pop value into temp local                                                                                                  ; stack_depth = 0
                                            CONST @global_0 ; Push global address                                                                                                      ; stack_depth = 1
                                            LOCAL_GET $10 ; Restore Value                                                                                                              ; stack_depth = 2
                                            STORE32 ; global.set 0                                                                                                                     ; stack_depth = 0
                                            JMP .if_6_end ; Jumping over else                                                                                                          ; stack_depth = 0
                                        .if_6_else: ; label = @10 entry depth = 0                                                                                                      ; stack_depth = 0
                                            LOCAL_GET $2                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 2
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                  ; stack_depth = 2
                                            LOCAL_TEE $1                                                                                                                               ; stack_depth = 2
                                            LOCAL_GET $4                                                                                                                               ; stack_depth = 3
                                            DIV_S                                                                                                                                      ; stack_depth = 2
                                            CONST 10                                                                                                                                   ; stack_depth = 3
                                            REM_S                                                                                                                                      ; stack_depth = 2
                                            CONST 2                                                                                                                                    ; stack_depth = 3
                                            SHL                                                                                                                                        ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_TEE $5                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $5                                                                                                                               ; stack_depth = 2
                                            LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                  ; stack_depth = 2
                                            CONST 1                                                                                                                                    ; stack_depth = 3
                                            SUB                                                                                                                                        ; stack_depth = 2
                                            LOCAL_TEE $5                                                                                                                               ; stack_depth = 2
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                 ; stack_depth = 0
                                            LOCAL_GET $3                                                                                                                               ; stack_depth = 1
                                            LOCAL_GET $5                                                                                                                               ; stack_depth = 2
                                            CONST 2                                                                                                                                    ; stack_depth = 3
                                            SHL                                                                                                                                        ; stack_depth = 2
                                            ADD                                                                                                                                        ; stack_depth = 1
                                            LOCAL_GET $1                                                                                                                               ; stack_depth = 2
                                            STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                 ; stack_depth = 0
                                            LOCAL_GET $6                                                                                                                               ; stack_depth = 1
                                            CONST 1                                                                                                                                    ; stack_depth = 2
                                            SUB                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $6                                                                                                                               ; stack_depth = 0
                                            LOCAL_GET $0                                                                                                                               ; stack_depth = 1
                                            CONST 4                                                                                                                                    ; stack_depth = 2
                                            SUB                                                                                                                                        ; stack_depth = 1
                                            LOCAL_SET $0                                                                                                                               ; stack_depth = 0
                                            JMP .loop_6_start ; relative depth = 1 entry depth = 0                                                                                     ; stack_depth = 0
                                        .if_6_end: ; label = @9 entry depth = 0                                                                                                        ; stack_depth = 0
                                    .loop_6_end: ; label = @8 entry depth = 0                                                                                                          ; stack_depth = 0
                                    JMP .if_5_end ; Jumping over else                                                                                                                  ; stack_depth = 0
                                .if_5_else: ; label = @8 entry depth = 0                                                                                                               ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $2                                                                                                                                       ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_TEE $1                                                                                                                                       ; stack_depth = 1
                                    CONST 4                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_TEE $5                                                                                                                                       ; stack_depth = 1
                                    LOCAL_GET $5                                                                                                                                       ; stack_depth = 2
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                          ; stack_depth = 2
                                    LOCAL_GET $1                                                                                                                                       ; stack_depth = 3
                                    LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                          ; stack_depth = 3
                                    ADD                                                                                                                                                ; stack_depth = 2
                                    STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                         ; stack_depth = 0
                                    LOCAL_GET $0                                                                                                                                       ; stack_depth = 1
                                    CONST 4                                                                                                                                            ; stack_depth = 2
                                    ADD                                                                                                                                                ; stack_depth = 1
                                    LOCAL_SET $0                                                                                                                                       ; stack_depth = 0
                                    JMP .loop_5_start ; relative depth = 1 entry depth = 0                                                                                             ; stack_depth = 0
                                .if_5_end: ; label = @7 entry depth = 0                                                                                                                ; stack_depth = 0
                            .loop_5_end: ; label = @6 entry depth = 0                                                                                                                  ; stack_depth = 0
                        .if_4_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                    .loop_4_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    LOCAL_GET $4                                                                                                                                                       ; stack_depth = 1
                    CONST 10                                                                                                                                                           ; stack_depth = 2
                    MUL                                                                                                                                                                ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    JMP .loop_2_start ; relative depth = 1 entry depth = 0                                                                                                             ; stack_depth = 0
                .if_2_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_2_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_2_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
            LOCAL_GET $-1                                                                                                                                                              ; stack_depth = 1
            CONST 1                                                                                                                                                                    ; stack_depth = 2
            SUB                                                                                                                                                                        ; stack_depth = 1
            LOCAL_SET $-1                                                                                                                                                              ; stack_depth = 0
            JMP .loop_0_start ; relative depth = 1 entry depth = 0                                                                                                                     ; stack_depth = 0
        .if_0_else: ; label = @2 entry depth = 0                                                                                                                                       ; stack_depth = 0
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
    u32[1]= 544

@global_1:
    u32[1]= 256

@global_2:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[244]= 0

@data_0:
;pos=256
    u8[254]= 141 55 0 0 26 73 0 0 60 244 0 0 118 115 0 0 11 196 0 0 87 219 0 0 191 163 0 0 211 24 0 0 97 170 0 0 24 129 0 0 0 139 0 0 73 169 0 0 214 44 0 0 146 226 0 0 43 92 0 0 217 155 0 0 54 187 0 0 169 130 0 0 132 189 0 0 218 125 0 0 196 112 0 0 48 39 0 0 110 85 0 0 90 80 0 0 138 173 0 0 233 206 0 0 196 11 0 0 183 130 0 0 42 36 0 0 136 161 0 0 197 48 0 0 253 75 0 0 18 125 0 0 159 96 0 0 19 46 0 0 155 12 0 0 127 25 0 0 240 193 0 0 9 97 0 0 150 48 0 0 20 142 0 0 220 121 0 0 248 95 0 0 246 213 0 0 93 164 0 0 68 62 0 0 209 191 0 0 28 182 0 0 74 70 0 0 164 229 0 0 72 141 0 0 109 171 0 0 249 225 0 0 252 193 0 0 242 14 0 0 156 207 0 0 2 83 0 0 253 112 0 0 145 184 0 0 128 217 0 0 189 185 0 0 162 244 0 0 145 235 0 0 178 213

@dummy_1:
    u8[65026]= 0 ;510

;end of data pos=65536