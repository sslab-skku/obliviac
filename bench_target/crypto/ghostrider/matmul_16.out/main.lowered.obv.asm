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
    CONST 0 ; 0/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 1/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 2/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 3/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 4/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 5/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 6/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 7/9 local                                                                                                                                                                ; stack_depth = 0
    CONST 0 ; 8/9 local                                                                                                                                                                ; stack_depth = 0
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
            LOCAL_SET $0                                                                                                                                                               ; stack_depth = 0
            CONST 256                                                                                                                                                                  ; stack_depth = 1
            LOCAL_SET $2                                                                                                                                                               ; stack_depth = 0
            .loop_1_start: ; label = @3                                                                                                                                                ; stack_depth = 0
                LOCAL_GET $0                                                                                                                                                           ; stack_depth = 1
                CONST 16                                                                                                                                                               ; stack_depth = 2
                NE                                                                                                                                                                     ; stack_depth = 1
                JZ .if_1_else ; label = @4                                                                                                                                             ; stack_depth = 0
                    CONST 0                                                                                                                                                            ; stack_depth = 1
                    LOCAL_SET $1                                                                                                                                                       ; stack_depth = 0
                    CONST 1280                                                                                                                                                         ; stack_depth = 1
                    LOCAL_SET $3                                                                                                                                                       ; stack_depth = 0
                    .loop_2_start: ; label = @5                                                                                                                                        ; stack_depth = 0
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 1
                        CONST 16                                                                                                                                                       ; stack_depth = 2
                        EQ                                                                                                                                                             ; stack_depth = 1
                        JZ .if_2_else ; label = @6                                                                                                                                     ; stack_depth = 0
                            LOCAL_GET $2                                                                                                                                               ; stack_depth = 1
                            CONST -64                                                                                                                                                  ; stack_depth = 2
                            SUB                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $2                                                                                                                                               ; stack_depth = 0
                            LOCAL_GET $0                                                                                                                                               ; stack_depth = 1
                            CONST 1                                                                                                                                                    ; stack_depth = 2
                            ADD                                                                                                                                                        ; stack_depth = 1
                            LOCAL_SET $0                                                                                                                                               ; stack_depth = 0
                            JMP .loop_1_start ; relative depth = 3 entry depth = 0                                                                                                     ; stack_depth = 0
                        .if_2_else: ; label = @5 entry depth = 0                                                                                                                       ; stack_depth = 0
                        .if_2_end: ; label = @5 entry depth = 0                                                                                                                        ; stack_depth = 0
                        CONST 0                                                                                                                                                        ; stack_depth = 1
                        LOCAL_SET $7                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $0                                                                                                                                                   ; stack_depth = 1
                        CONST 6                                                                                                                                                        ; stack_depth = 2
                        SHL                                                                                                                                                            ; stack_depth = 1
                        CONST 2304                                                                                                                                                     ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_GET $1                                                                                                                                                   ; stack_depth = 2
                        CONST 2                                                                                                                                                        ; stack_depth = 3
                        SHL                                                                                                                                                            ; stack_depth = 2
                        ADD                                                                                                                                                            ; stack_depth = 1
                        LOCAL_TEE $8                                                                                                                                                   ; stack_depth = 1
                        CONST 0                                                                                                                                                        ; stack_depth = 2
                        STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                                     ; stack_depth = 0
                        LOCAL_GET $2                                                                                                                                                   ; stack_depth = 1
                        LOCAL_SET $4                                                                                                                                                   ; stack_depth = 0
                        LOCAL_GET $3                                                                                                                                                   ; stack_depth = 1
                        LOCAL_SET $5                                                                                                                                                   ; stack_depth = 0
                        CONST 16                                                                                                                                                       ; stack_depth = 1
                        LOCAL_SET $6                                                                                                                                                   ; stack_depth = 0
                        .loop_3_start: ; label = @6                                                                                                                                    ; stack_depth = 0
                            LOCAL_GET $6                                                                                                                                               ; stack_depth = 1
                            JZ .if_3_else ; label = @7                                                                                                                                 ; stack_depth = 0
                                LOCAL_GET $8                                                                                                                                           ; stack_depth = 1
                                LOCAL_GET $7                                                                                                                                           ; stack_depth = 2
                                LOCAL_GET $5                                                                                                                                           ; stack_depth = 3
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 3
                                LOCAL_GET $4                                                                                                                                           ; stack_depth = 4
                                LOAD32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                              ; stack_depth = 4
                                MUL                                                                                                                                                    ; stack_depth = 3
                                ADD                                                                                                                                                    ; stack_depth = 2
                                LOCAL_TEE $7                                                                                                                                           ; stack_depth = 2
                                STORE32 ; memarg = MemArg { align: 2, max_align: 2, offset: 0, memory: 0 }                                                                             ; stack_depth = 0
                                LOCAL_GET $4                                                                                                                                           ; stack_depth = 1
                                CONST 4                                                                                                                                                ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_SET $4                                                                                                                                           ; stack_depth = 0
                                LOCAL_GET $5                                                                                                                                           ; stack_depth = 1
                                CONST -64                                                                                                                                              ; stack_depth = 2
                                SUB                                                                                                                                                    ; stack_depth = 1
                                LOCAL_SET $5                                                                                                                                           ; stack_depth = 0
                                LOCAL_GET $6                                                                                                                                           ; stack_depth = 1
                                CONST 1                                                                                                                                                ; stack_depth = 2
                                SUB                                                                                                                                                    ; stack_depth = 1
                                LOCAL_SET $6                                                                                                                                           ; stack_depth = 0
                                JMP .loop_3_start ; relative depth = 1 entry depth = 0                                                                                                 ; stack_depth = 0
                            .if_3_else: ; label = @7 entry depth = 0                                                                                                                   ; stack_depth = 0
                                LOCAL_GET $3                                                                                                                                           ; stack_depth = 1
                                CONST 4                                                                                                                                                ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_SET $3                                                                                                                                           ; stack_depth = 0
                                LOCAL_GET $1                                                                                                                                           ; stack_depth = 1
                                CONST 1                                                                                                                                                ; stack_depth = 2
                                ADD                                                                                                                                                    ; stack_depth = 1
                                LOCAL_SET $1                                                                                                                                           ; stack_depth = 0
                                JMP .loop_2_start ; relative depth = 2 entry depth = 0                                                                                                 ; stack_depth = 0
                            .if_3_end: ; label = @6 entry depth = 0                                                                                                                    ; stack_depth = 0
                            EXIT ; Unreachable                                                                                                                                         ; stack_depth = 0
                        .loop_3_end: ; label = @5 entry depth = 0                                                                                                                      ; stack_depth = 0
                        EXIT ; Unreachable                                                                                                                                             ; stack_depth = 0
                    .loop_2_end: ; label = @4 entry depth = 0                                                                                                                          ; stack_depth = 0
                    EXIT ; Unreachable                                                                                                                                                 ; stack_depth = 0
                .if_1_else: ; label = @3 entry depth = 0                                                                                                                               ; stack_depth = 0
                .if_1_end: ; label = @3 entry depth = 0                                                                                                                                ; stack_depth = 0
            .loop_1_end: ; label = @2 entry depth = 0                                                                                                                                  ; stack_depth = 0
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
    u32[1]= 256

@global_1:
    u32[1]= 1280

@global_2:
    u32[1]= 2304

@global_3:
    u32[1]= 0

;; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@dummy_0:
    u8[240]= 0

@data_0:
;pos=256
    u8[2045]= 181 0 0 0 90 0 0 0 27 0 0 0 156 0 0 0 141 0 0 0 6 0 0 0 1 0 0 0 67 0 0 0 74 0 0 0 55 0 0 0 185 0 0 0 203 0 0 0 112 0 0 0 110 0 0 0 212 0 0 0 70 0 0 0 111 0 0 0 207 0 0 0 4 0 0 0 187 0 0 0 173 0 0 0 44 0 0 0 56 0 0 0 194 0 0 0 94 0 0 0 126 0 0 0 191 0 0 0 17 0 0 0 152 0 0 0 81 0 0 0 172 0 0 0 180 0 0 0 213 0 0 0 9 0 0 0 79 0 0 0 212 0 0 0 28 0 0 0 204 0 0 0 114 0 0 0 125 0 0 0 149 0 0 0 36 0 0 0 176 0 0 0 254 0 0 0 159 0 0 0 234 0 0 0 142 0 0 0 228 0 0 0 46 0 0 0 117 0 0 0 225 0 0 0 156 0 0 0 234 0 0 0 174 0 0 0 251 0 0 0 127 0 0 0 221 0 0 0 134 0 0 0 225 0 0 0 137 0 0 0 146 0 0 0 217 0 0 0 124 0 0 0 205 0 0 0 9 0 0 0 132 0 0 0 153 0 0 0 226 0 0 0 71 0 0 0 93 0 0 0 180 0 0 0 134 0 0 0 4 0 0 0 155 0 0 0 22 0 0 0 59 0 0 0 52 0 0 0 130 0 0 0 168 0 0 0 62 0 0 0 24 0 0 0 157 0 0 0 102 0 0 0 102 0 0 0 47 0 0 0 74 0 0 0 219 0 0 0 94 0 0 0 211 0 0 0 1 0 0 0 51 0 0 0 157 0 0 0 161 0 0 0 95 0 0 0 228 0 0 0 60 0 0 0 153 0 0 0 91 0 0 0 93 0 0 0 246 0 0 0 97 0 0 0 127 0 0 0 4 0 0 0 164 0 0 0 136 0 0 0 151 0 0 0 192 0 0 0 197 0 0 0 63 0 0 0 18 0 0 0 23 0 0 0 150 0 0 0 81 0 0 0 3 0 0 0 126 0 0 0 115 0 0 0 101 0 0 0 62 0 0 0 157 0 0 0 119 0 0 0 105 0 0 0 199 0 0 0 184 0 0 0 162 0 0 0 115 0 0 0 91 0 0 0 200 0 0 0 189 0 0 0 86 0 0 0 34 0 0 0 121 0 0 0 255 0 0 0 210 0 0 0 64 0 0 0 152 0 0 0 47 0 0 0 175 0 0 0 141 0 0 0 19 0 0 0 13 0 0 0 72 0 0 0 170 0 0 0 57 0 0 0 153 0 0 0 242 0 0 0 161 0 0 0 12 0 0 0 168 0 0 0 225 0 0 0 199 0 0 0 228 0 0 0 69 0 0 0 7 0 0 0 81 0 0 0 104 0 0 0 134 0 0 0 203 0 0 0 252 0 0 0 6 0 0 0 97 0 0 0 53 0 0 0 116 0 0 0 156 0 0 0 28 0 0 0 49 0 0 0 248 0 0 0 3 0 0 0 36 0 0 0 96 0 0 0 50 0 0 0 2 0 0 0 80 0 0 0 106 0 0 0 14 0 0 0 245 0 0 0 206 0 0 0 123 0 0 0 93 0 0 0 204 0 0 0 205 0 0 0 2 0 0 0 36 0 0 0 186 0 0 0 180 0 0 0 128 0 0 0 228 0 0 0 240 0 0 0 68 0 0 0 208 0 0 0 4 0 0 0 158 0 0 0 152 0 0 0 172 0 0 0 25 0 0 0 67 0 0 0 28 0 0 0 97 0 0 0 231 0 0 0 95 0 0 0 23 0 0 0 245 0 0 0 102 0 0 0 100 0 0 0 179 0 0 0 199 0 0 0 94 0 0 0 8 0 0 0 46 0 0 0 244 0 0 0 118 0 0 0 214 0 0 0 229 0 0 0 140 0 0 0 96 0 0 0 134 0 0 0 126 0 0 0 245 0 0 0 26 0 0 0 49 0 0 0 21 0 0 0 79 0 0 0 107 0 0 0 225 0 0 0 211 0 0 0 189 0 0 0 128 0 0 0 40 0 0 0 21 0 0 0 240 0 0 0 223 0 0 0 77 0 0 0 33 0 0 0 166 0 0 0 188 0 0 0 234 0 0 0 211 0 0 0 79 0 0 0 199 0 0 0 107 0 0 0 174 0 0 0 137 0 0 0 3 0 0 0 79 0 0 0 161 0 0 0 191 0 0 0 247 0 0 0 130 0 0 0 211 0 0 0 155 0 0 0 123 0 0 0 121 0 0 0 200 0 0 0 184 0 0 0 149 0 0 0 161 0 0 0 204 0 0 0 38 0 0 0 174 0 0 0 133 0 0 0 120 0 0 0 31 0 0 0 65 0 0 0 22 0 0 0 217 0 0 0 102 0 0 0 215 0 0 0 111 0 0 0 93 0 0 0 88 0 0 0 193 0 0 0 208 0 0 0 12 0 0 0 216 0 0 0 172 0 0 0 169 0 0 0 251 0 0 0 189 0 0 0 162 0 0 0 167 0 0 0 2 0 0 0 202 0 0 0 138 0 0 0 89 0 0 0 66 0 0 0 196 0 0 0 135 0 0 0 38 0 0 0 110 0 0 0 89 0 0 0 111 0 0 0 133 0 0 0 124 0 0 0 151 0 0 0 79 0 0 0 243 0 0 0 119 0 0 0 185 0 0 0 81 0 0 0 182 0 0 0 87 0 0 0 205 0 0 0 172 0 0 0 123 0 0 0 76 0 0 0 129 0 0 0 20 0 0 0 12 0 0 0 228 0 0 0 62 0 0 0 164 0 0 0 108 0 0 0 2 0 0 0 40 0 0 0 49 0 0 0 13 0 0 0 76 0 0 0 251 0 0 0 206 0 0 0 153 0 0 0 37 0 0 0 56 0 0 0 135 0 0 0 114 0 0 0 108 0 0 0 54 0 0 0 90 0 0 0 156 0 0 0 179 0 0 0 254 0 0 0 84 0 0 0 31 0 0 0 254 0 0 0 166 0 0 0 114 0 0 0 84 0 0 0 8 0 0 0 208 0 0 0 80 0 0 0 212 0 0 0 245 0 0 0 117 0 0 0 12 0 0 0 174 0 0 0 87 0 0 0 116 0 0 0 36 0 0 0 175 0 0 0 235 0 0 0 86 0 0 0 109 0 0 0 17 0 0 0 3 0 0 0 178 0 0 0 96 0 0 0 121 0 0 0 74 0 0 0 15 0 0 0 123 0 0 0 47 0 0 0 67 0 0 0 176 0 0 0 79 0 0 0 45 0 0 0 16 0 0 0 233 0 0 0 171 0 0 0 234 0 0 0 208 0 0 0 35 0 0 0 23 0 0 0 58 0 0 0 6 0 0 0 42 0 0 0 70 0 0 0 137 0 0 0 24 0 0 0 9 0 0 0 118 0 0 0 137 0 0 0 21 0 0 0 114 0 0 0 85 0 0 0 151 0 0 0 34 0 0 0 34 0 0 0 205 0 0 0 120 0 0 0 72 0 0 0 210 0 0 0 89 0 0 0 172 0 0 0 83 0 0 0 36 0 0 0 20 0 0 0 21 0 0 0 31 0 0 0 65 0 0 0 234 0 0 0 167 0 0 0 205 0 0 0 117 0 0 0 73 0 0 0 139 0 0 0 21 0 0 0 46 0 0 0 175 0 0 0 196 0 0 0 114 0 0 0 246 0 0 0 124 0 0 0 148 0 0 0 192 0 0 0 196 0 0 0 77 0 0 0 111 0 0 0 96 0 0 0 156 0 0 0 114 0 0 0 3 0 0 0 202 0 0 0 47 0 0 0 230 0 0 0 2 0 0 0 127 0 0 0 245 0 0 0 200 0 0 0 124 0 0 0 57 0 0 0 101 0 0 0 72 0 0 0 205 0 0 0 107 0 0 0 33 0 0 0 90 0 0 0 50 0 0 0 54 0 0 0 119 0 0 0 42 0 0 0 148 0 0 0 203 0 0 0 29 0 0 0 112 0 0 0 232 0 0 0 170 0 0 0 125 0 0 0 14 0 0 0 65 0 0 0 166 0 0 0 167 0 0 0 254 0 0 0 246 0 0 0 233 0 0 0 196 0 0 0 126 0 0 0 137 0 0 0 22 0 0 0 214 0 0 0 97 0 0 0 109 0 0 0 144 0 0 0 177 0 0 0 57 0 0 0 14 0 0 0 177 0 0 0 27 0 0 0 119 0 0 0 181 0 0 0 123 0 0 0 54 0 0 0 186 0 0 0 11 0 0 0 120 0 0 0 152 0 0 0 75 0 0 0 126 0 0 0 231 0 0 0 51 0 0 0 3 0 0 0 117 0 0 0 28 0 0 0 194 0 0 0 252 0 0 0 42 0 0 0 142 0 0 0 115 0 0 0 121 0 0 0 31 0 0 0 238 0 0 0 52 0 0 0 144 0 0 0 79 0 0 0 19 0 0 0 167 0 0 0 195 0 0 0 246 0 0 0 148 0 0 0 51 0 0 0 233 0 0 0 21 0 0 0 49 0 0 0 85 0 0 0 57 0 0 0 120 0 0 0 161 0 0 0 57 0 0 0 66 0 0 0 94 0 0 0 29 0 0 0 1 0 0 0 83 0 0 0 222 0 0 0 222

@dummy_1:
    u8[63235]= 0 ;2301

;end of data pos=65536