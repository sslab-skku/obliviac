(module
  (type $t0 (func (param i32 i32) (result i32)))
  (func $findmax_i32 (type $t0) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    (local.set $p1
      (select
        (local.get $p1)
        (i32.const 0)
        (i32.gt_s
          (local.get $p1)
          (i32.const 0))))
    (local.set $l2
      (i32.load
        (local.get $p0)))
    (loop $L0 (result i32)
      (if $I1 (result i32)
        (local.get $p1)
        (then
          (local.set $l2
            (select
              (local.tee $l3
                (i32.load
                  (local.get $p0)))
              (local.get $l2)
              (i32.lt_s
                (local.get $l2)
                (local.get $l3))))
          (local.set $p0
            (i32.add
              (local.get $p0)
              (i32.const 4)))
          (local.set $p1
            (i32.sub
              (local.get $p1)
              (i32.const 1)))
          (br $L0))
        (else
          (local.get $l2)))))
  (memory $memory 2)
  (export "memory" (memory 0))
  (export "findmax_i32" (func $findmax_i32)))
