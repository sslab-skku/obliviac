(module
  (type $t0 (func (result i32)))
  (func $entry (type $t0) (result i32)
    (local $l0 i32) (local $l1 i32) (local $l2 i32) (local $l3 i32)
    i32.const 1024
    local.set $l1
    i32.const 1044
    i32.load
    local.tee $l0
    i32.const 0
    local.get $l0
    i32.const 0
    i32.gt_s
    select
    local.set $l2
    i32.const 1024
    i32.load
    local.set $l0
    loop $L0 (result i32)
      local.get $l2
      if $I1 (result i32)
        local.get $l1
        i32.load
        local.tee $l3
        local.get $l0
        local.get $l0
        local.get $l3
        i32.lt_s
        select
        local.set $l0
        local.get $l1
        i32.const 4
        i32.add
        local.set $l1
        local.get $l2
        i32.const 1
        i32.sub
        local.set $l2
        br $L0
      else
        local.get $l0
      end
    end)
  (memory $memory 2)
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (data $d0 (i32.const 1024) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\05"))
