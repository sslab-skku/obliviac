@add:
    ; TODO: bp+=2
    local_get 0
    local_get 1
    add
    local_set 1 ; Last local is the return value
    ret         ; pop ret_addr and jump to it

@call_add:
    const 1
    const 2
    const @add
    call
    exit
