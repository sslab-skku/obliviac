(module
  (type $t0 (func (param i32 i32) (result i32)))
  (type $t1 (func (result i32)))
  (func $findmax (type $t0) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    local.get $p0
    i32.const 4
    i32.add
    local.set $l2
    local.get $p1
    i32.const 1
    local.get $p1
    i32.const 1
    i32.gt_s
    select
    i32.const 1
    i32.sub
    local.set $p1
    local.get $p0
    i32.load
    local.set $p0
    loop $L0 (result i32)
      local.get $p1
      if $I1 (result i32)
        local.get $l2
        i32.load
        local.tee $l3
        local.get $p0
        local.get $p0
        local.get $l3
        i32.lt_s
        select
        local.set $p0
        local.get $l2
        i32.const 4
        i32.add
        local.set $l2
        local.get $p1
        i32.const 1
        i32.sub
        local.set $p1
        br $L0
      else
        local.get $p0
      end
    end)
  (func $_start (type $t1) (result i32)
    i32.const 1024
    i32.const 5
    call $findmax)
  (memory $memory 2)
  (export "memory" (memory 0))
  (export "findmax" (func $findmax))
  (export "_start" (func $_start))
  (data $d0 (i32.const 1024) "\0a\00\00\00\04\00\00\00\19\00\00\00\12\00\00\00\02"))
