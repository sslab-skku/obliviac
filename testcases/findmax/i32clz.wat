(module
  (func $i32_clz (param $x i32) (result i32)
    (local $count i32)
    (local $mask i32)
    ;; Initialize count = 0 and mask = 0x80000000
    i32.const 0
    local.set $count
    i32.const 2147483648  ;; 0x80000000
    local.set $mask

    (block $done
      (loop $loop
        ;; If mask is 0, all bits have been checked.
        local.get $mask
        i32.const 0
        i32.eq
        br_if $done

        ;; If (x AND mask) != 0 then a 1 was found; break out.
        local.get $x
        local.get $mask
        i32.and
        i32.const 0
        i32.ne
        br_if $done

        ;; Otherwise, increment the count.
        local.get $count
        i32.const 1
        i32.add
        local.set $count

        ;; Shift the mask right logically by 1.
        local.get $mask
        i32.const 1
        i32.shr_u
        local.set $mask

        br $loop
      )
    )
    ;; Return the count of leading zeros.
    local.get $count
  )
  (export "i32_clz" (func $i32_clz))
  )