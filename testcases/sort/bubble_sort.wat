(module
  (type $t0 (func (param i32 i32)))
  (type $t1 (func (result i32)))
  (func $bubble_sort (type $t0) (param $p0 i32) (param $p1 i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32)
    local.get $p1
    i32.const 1
    i32.sub
    local.tee $l2
    i32.const 0
    local.get $l2
    i32.const 0
    i32.gt_s
    select
    local.set $l6
    loop $L0
      local.get $l3
      local.get $l6
      i32.ne
      if $I1
        local.get $l2
        i32.const 0
        local.get $l2
        i32.const 0
        i32.gt_s
        select
        local.set $l4
        local.get $p0
        local.set $p1
        loop $L2
          local.get $l4
          i32.eqz
          if $I3
            local.get $l2
            i32.const 1
            i32.sub
            local.set $l2
            local.get $l3
            i32.const 1
            i32.add
            local.set $l3
            br $L0
          end
          local.get $p1
          i32.load
          local.tee $l7
          local.get $p1
          i32.const 4
          i32.add
          local.tee $l5
          i32.load
          local.tee $l8
          i32.gt_s
          if $I4
            local.get $p1
            local.get $l8
            i32.store
            local.get $l5
            local.get $l7
            i32.store
          end
          local.get $l4
          i32.const 1
          i32.sub
          local.set $l4
          local.get $l5
          local.set $p1
          br $L2
        end
        unreachable
      end
    end)
  (func $_start (type $t1) (result i32)
    i32.const 1024
    i32.const 1044
    i32.load
    call $bubble_sort
    i32.const 0)
  (memory $memory 2)
  (global $g_data i32 (i32.const 1024))
  (global $g_len i32 (i32.const 1044))
  (export "memory" (memory 0))
  (export "bubble_sort" (func $bubble_sort))
  (export "_start" (func $_start))
  (export "g_data" (global 0))
  (export "g_len" (global 1))
  (data $d0 (i32.const 1024) "\0a\00\00\00\04\00\00\00\19\00\00\00\12\00\00\00\02\00\00\00\05"))
