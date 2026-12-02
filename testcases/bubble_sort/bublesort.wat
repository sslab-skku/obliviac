(module
  (type $t0 (func))
  (type $t1 (func (param i32 i32)))
  (type $t2 (func (result i32)))
  (func $__wasm_call_ctors (type $t0)
    nop)
  (func $bubbleSort (type $t1) (param $p0 i32) (param $p1 i32)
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
    local.set $l5
    loop $L0
      local.get $l3
      local.get $l5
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
          block $B3
            local.get $l4
            if $I4
              local.get $p1
              i32.load
              local.tee $l6
              local.get $p1
              i32.const 4
              i32.add
              local.tee $l7
              i32.load
              local.tee $l8
              i32.le_s
              br_if $B3
              local.get $p1
              local.get $l8
              i32.store
              local.get $p1
              i32.const 4
              i32.add
              local.get $l6
              i32.store
              br $B3
            end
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
          local.get $l4
          i32.const 1
          i32.sub
          local.set $l4
          local.get $l7
          local.set $p1
          br $L2
        end
        unreachable
      end
    end)
  (func $_start (type $t2) (result i32)
    i32.const 1024
    i32.const 7
    call $bubbleSort
    i32.const 1024
    i32.load)
  (memory $memory 2)
  (global $arr i32 (i32.const 1024))
  (global $__dso_handle i32 (i32.const 1024))
  (global $__data_end i32 (i32.const 1052))
  (global $__global_base i32 (i32.const 1024))
  (global $__heap_base i32 (i32.const 66592))
  (global $__memory_base i32 (i32.const 0))
  (global $__table_base i32 (i32.const 1))
  (export "memory" (memory 0))
  (export "__wasm_call_ctors" (func $__wasm_call_ctors))
  (export "bubbleSort" (func $bubbleSort))
  (export "_start" (func $_start))
  (export "arr" (global 0))
  (export "__dso_handle" (global 1))
  (export "__data_end" (global 2))
  (export "__global_base" (global 3))
  (export "__heap_base" (global 4))
  (export "__memory_base" (global 5))
  (export "__table_base" (global 6))
  (data $d0 (i32.const 1024) "@\00\00\00\22\00\00\00\19\00\00\00\0c\00\00\00\16\00\00\00\0b\00\00\00Z"))
