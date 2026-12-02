(module
  (type $t0 (func (result i32)))
  (type $t1 (func))
  (type $t2 (func (param i32 i32) (result i32)))
  (func $__wasm_call_ctors (type $t1)
    nop)
  (func $my_strcmp (type $t2) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    loop $L0
      block $B1
        local.get $p1
        i32.load8_u
        local.set $l2
        local.get $p0
        i32.load8_u
        local.tee $l3
        i32.eqz
        br_if $B1
        local.get $l2
        i32.eqz
        if $I2
          i32.const 0
          local.set $l2
          br $B1
        end
        local.get $l2
        local.get $l3
        i32.ne
        br_if $B1
        local.get $p1
        i32.const 1
        i32.add
        local.set $p1
        local.get $p0
        i32.const 1
        i32.add
        local.set $p0
        br $L0
      end
    end
    local.get $l3
    i32.const 24
    i32.shl
    i32.const 24
    i32.shr_s
    local.get $l2
    i32.const 24
    i32.shl
    i32.const 24
    i32.shr_s
    i32.sub)
  (func $test1 (type $t0) (result i32)
    i32.const 1024
    i32.const 1024
    call $my_strcmp)
  (func $test2 (type $t0) (result i32)
    i32.const 1024
    i32.const 1030
    call $my_strcmp)
  (func $test3 (type $t0) (result i32)
    i32.const 1024
    i32.const 1036
    call $my_strcmp)
  (func $test4 (type $t0) (result i32)
    i32.const 1024
    i32.const 1042
    call $my_strcmp)
  (func $test5 (type $t0) (result i32)
    i32.const 1042
    i32.const 1024
    call $my_strcmp)
  (memory $memory 2)
  (global $__dso_handle i32 (i32.const 1024))
  (global $__data_end i32 (i32.const 1049))
  (global $__global_base i32 (i32.const 1024))
  (global $__heap_base i32 (i32.const 66592))
  (global $__memory_base i32 (i32.const 0))
  (global $__table_base i32 (i32.const 1))
  (export "memory" (memory 0))
  (export "__wasm_call_ctors" (func $__wasm_call_ctors))
  (export "my_strcmp" (func $my_strcmp))
  (export "test1" (func $test1))
  (export "test2" (func $test2))
  (export "test3" (func $test3))
  (export "test4" (func $test4))
  (export "test5" (func $test5))
  (export "__dso_handle" (global 0))
  (export "__data_end" (global 1))
  (export "__global_base" (global 2))
  (export "__heap_base" (global 3))
  (export "__memory_base" (global 4))
  (export "__table_base" (global 5))
  (data $d0 (i32.const 1024) "hello\00world\00HELLO\00hello!"))
