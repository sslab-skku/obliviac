!CODE:
; (arr, len, num) -> cnt
;  -3    -2   -1
@counter:
    ; local[3]= l0 $l_cnt $l_tmp
    seek_sp 3
    local_set $0 0   ; i
    local_set $1 0   ; cnt
    local_set $2 0   ; tmp

    .loop:
        ; break if i >= len
        ge_u $0 $-2
        jif .loop_end

        ; tmp = *(arr + i*4)
        shl $0 2
        add $-3
        load32
        local_set $2

        ; tmp == num ?
        eq $2 $-1

        ; cnt += tmp == num
        local_get $1
        add
        local_set $1

        ; i++
        add $0 1
        local_set $0

        jmp .loop

    .loop_end:

    local_set $-3 $1

    seek_sp -5 ; +3 locals +3 params, -1 return
    ret

@entry:
    const @g_arr_u32
    load32 @g_arr_len
    load32 @g_num
    call @counter
    exit


!DATA:
@g_num:
u32= {{num}}

@g_arr_len:
u32= {{arr_len}}

@g_arr_u32:
u32[{{arr_len}}]= {{arr_u32}}