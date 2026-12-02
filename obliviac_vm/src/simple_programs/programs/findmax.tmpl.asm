!CODE:
; (arr, len) -> max
@findmax:
    ; local[3]= l0 $l_max $l_tmp
    seek_sp 3
    local_set $0 0   ; i
    local_set $1 0   ; max
    local_set $2 0   ; tmp

    .loop:
        ; if i < len
        lt_u $0 $-1
            jz .loop_end

            ; tmp = *(arr + i*4)
            shl $0 2
            add $-2
            load32
            local_set $2

            ; tmp >= max ?
            ge_u $2 $1
            jz .else

            local_set $1 $2

            .else:

            ; i++
            add $0 1
            local_set $0

            jmp .loop

    .loop_end:

    local_set $-2 $1

    ; seek_sp -4 ; +3 locals +2 params, -1 return
    ret

@entry:
    const @g_arr_u32
    load32 @g_arr_len
    call @findmax
    seek_sp -1
    exit


!DATA:
@g_arr_len:
u32= {{arr_len}}

@g_arr_u32:
u32[{{arr_len}}]= {{arr_u32}}