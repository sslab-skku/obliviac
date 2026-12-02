(module
  (type $t0 (func (param i32 i32 i32)))
  (type $t1 (func (result i32)))
  (func $fill_arr (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32)
    (local.set $p1
      (select
        (local.get $p1)
        (i32.const 0)
        (i32.gt_s
          (local.get $p1)
          (i32.const 0))))
    (loop $L0
      (if $I1
        (local.get $p1)
        (then
          (i32.store
            (local.get $p0)
            (local.get $p2))
          (local.set $p0
            (i32.add
              (local.get $p0)
              (i32.const 4)))
          (local.set $p1
            (i32.sub
              (local.get $p1)
              (i32.const 1)))
          (br $L0)))))
  (func $_start (type $t1) (result i32)
    (call $fill_arr
      (i32.const 1024)
      (i32.load
        (i32.const 1044))
      (i32.const 51966))
    (i32.const 0))
  (memory $memory 2)
  (global $g_data i32 (i32.const 1024))
  (global $g_len i32 (i32.const 1044))
  (export "memory" (memory 0))
  (export "fill_arr" (func $fill_arr))
  (export "_start" (func $_start))
  (export "g_data" (global 0))
  (export "g_len" (global 1))
  (data $d0 (i32.const 1024) "\0a\00\00\00\04\00\00\00\19\00\00\00\12\00\00\00\02\00\00\00\05"))
