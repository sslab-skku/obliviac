!CODE:
; (cycles) -> (cnt)
;  -1
@idle:
    seek_sp 3
    local_set $0 0   ; cnt_0
    local_set $1 0   ; cnt_1
    local_set $2 0   ; cnt_2

    .loop0:
        add $0 1
        local_set $0
        ge_u $0 $-1
        jif .loop0_end

        .loop1:
            add $1 1
            local_set $1
            ge_u $1 $-1
            jif .loop1_end

            .loop2:
                add $2 1
                local_set $2
                ge_u $2 $-1
                jif .loop2_end

                jmp .loop2
            .loop2_end:
            jmp .loop1 
        .loop1_end:
        jmp .loop0
    .loop0_end:


    local_get $2
    seek_sp -3 ;
    ret

@entry:
    const {{idle_cycles}}
    call @idle
    exit


!DATA: