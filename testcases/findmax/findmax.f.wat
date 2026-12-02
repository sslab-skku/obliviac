(module
  (type $t0 (func (param i32 i32) (result i32)))
  (type $t1 (func (result i32)))
  (func $findmax (type $t0) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    (local.set $l2
      (i32.add
        (local.get $p0)
        (i32.const 4)))
    (local.set $p1
      (i32.sub
        (select
          (local.get $p1)
          (i32.const 1)
          (i32.gt_s
            (local.get $p1)
            (i32.const 1)))
        (i32.const 1)))
    (local.set $p0
      (i32.load
        (local.get $p0)))
    (loop $L0 (result i32)
      (if $I1 (result i32)
        (local.get $p1)
        (then
          (local.set $p0
            (select
              (local.tee $l3
                (i32.load
                  (local.get $l2)))
              (local.get $p0)
              (i32.lt_s
                (local.get $p0)
                (local.get $l3))))
          (local.set $l2
            (i32.add
              (local.get $l2)
              (i32.const 4)))
          (local.set $p1
            (i32.sub
              (local.get $p1)
              (i32.const 1)))
          (br $L0))
        (else
          (local.get $p0)))))
  (func $_start (type $t1) (result i32)
    (call $findmax
      (i32.const 1024)
      (i32.const 5)))
  (memory $memory 2)
  (export "memory" (memory 0))
  (export "findmax" (func $findmax))
  (export "_start" (func $_start))
  (data $d0 (i32.const 1024) "\0a\00\00\00\04\00\00\00\19\00\00\00\12\00\00\00\02"))
