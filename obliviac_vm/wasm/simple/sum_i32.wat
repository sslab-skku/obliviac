(module
  (type $t0 (func (param i32 i32) (result i32)))
  (func $sum_i32 (type $t0) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32)
    local.get $p1
    i32.const 0
    local.get $p1
    i32.const 0
    i32.gt_s
    select
    local.set $p1
    loop $L0 (result i32)
      local.get $p1
      if $I1 (result i32)
        local.get $p1
        i32.const 1
        i32.sub
        local.set $p1
        local.get $p0
        i32.load
        local.get $l2
        i32.add
        local.set $l2
        local.get $p0
        i32.const 4
        i32.add
        local.set $p0
        br $L0
      else
        local.get $l2
      end
    end)
  (memory $memory 2)
  (export "memory" (memory 0))
  (export "sum_i32" (func $sum_i32)))
