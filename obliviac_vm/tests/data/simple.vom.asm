!CODE:
@entry__sum_1_to_10:
    seek_sp 2

    const 0
    local_set 0

    const 0
    local_set 1

'entry:
    const 10
    local_get 0
    eq

    jif 'done
        local_get 0
        add 1
        local_tee 0
        local_get 1
        add
        local_set 1
        jmp 'entry
'done:
    local_get 1
    exit

@entry__seek_cmp_jif_ret_0xaa:
    seek_sp 2
    const 1
    local_set 0
    const 2
    local_set 1

    local_get 0
    local_get 1
    eq
    jif 'not_eq
        exit 0xaa

    'not_eq:
        exit 0xbb
