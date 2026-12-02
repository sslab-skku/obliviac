(module
  (type $t0 (func (param i32) (result i32)))
  (type $t1 (func (param i32 i32) (result i32)))
  (type $t2 (func (result i32)))
  (type $t3 (func (param i32 i32)))
  (type $t4 (func (param i32)))
  (func $f0 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32)
    global.get $g0
    i32.const 96
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    i32.const 352
    i32.store offset=92
    local.get $l2
    local.get $p0
    i32.store offset=88
    local.get $l2
    local.get $p1
    i32.store offset=84
    local.get $l2
    i32.const 336
    i32.store offset=80
    block $B0
      local.get $l2
      i32.load offset=80
      i32.eqz
      if $I1
        local.get $l2
        i32.const 1634760805
        i32.store offset=76
        local.get $l2
        i32.const 857760878
        i32.store offset=56
        local.get $l2
        i32.const 2036477234
        i32.store offset=36
        local.get $l2
        i32.const 1797285236
        i32.store offset=16
        br $B0
      end
      local.get $l2
      local.get $l2
      i32.load offset=80
      call $f1
      i32.store offset=76
      local.get $l2
      local.get $l2
      i32.load offset=80
      i32.const 4
      i32.add
      call $f1
      i32.store offset=56
      local.get $l2
      local.get $l2
      i32.load offset=80
      i32.const 8
      i32.add
      call $f1
      i32.store offset=36
      local.get $l2
      local.get $l2
      i32.load offset=80
      i32.const 12
      i32.add
      call $f1
      i32.store offset=16
    end
    local.get $l2
    local.get $l2
    i32.load offset=84
    call $f1
    i32.store offset=72
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 4
    i32.add
    call $f1
    i32.store offset=68
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 8
    i32.add
    call $f1
    i32.store offset=64
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 12
    i32.add
    call $f1
    i32.store offset=60
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 16
    i32.add
    call $f1
    i32.store offset=32
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 20
    i32.add
    call $f1
    i32.store offset=28
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 24
    i32.add
    call $f1
    i32.store offset=24
    local.get $l2
    local.get $l2
    i32.load offset=84
    i32.const 28
    i32.add
    call $f1
    i32.store offset=20
    local.get $l2
    local.get $l2
    i32.load offset=88
    call $f1
    i32.store offset=52
    local.get $l2
    local.get $l2
    i32.load offset=88
    i32.const 4
    i32.add
    call $f1
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=88
    i32.const 8
    i32.add
    call $f1
    i32.store offset=44
    local.get $l2
    local.get $l2
    i32.load offset=88
    i32.const 12
    i32.add
    call $f1
    i32.store offset=40
    local.get $l2
    i32.const 20
    i32.store offset=12
    loop $L2
      local.get $l2
      i32.load offset=12
      i32.const 0
      i32.gt_s
      if $I3
        local.get $l2
        local.get $l2
        i32.load offset=76
        local.get $l2
        i32.load offset=28
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=60
        i32.xor
        i32.store offset=60
        local.get $l2
        local.get $l2
        i32.load offset=60
        local.get $l2
        i32.load offset=76
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=44
        i32.xor
        i32.store offset=44
        local.get $l2
        local.get $l2
        i32.load offset=44
        local.get $l2
        i32.load offset=60
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=28
        i32.xor
        i32.store offset=28
        local.get $l2
        local.get $l2
        i32.load offset=28
        local.get $l2
        i32.load offset=44
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=76
        i32.xor
        i32.store offset=76
        local.get $l2
        local.get $l2
        i32.load offset=56
        local.get $l2
        i32.load offset=72
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=40
        i32.xor
        i32.store offset=40
        local.get $l2
        local.get $l2
        i32.load offset=40
        local.get $l2
        i32.load offset=56
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=24
        i32.xor
        i32.store offset=24
        local.get $l2
        local.get $l2
        i32.load offset=24
        local.get $l2
        i32.load offset=40
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=72
        i32.xor
        i32.store offset=72
        local.get $l2
        local.get $l2
        i32.load offset=72
        local.get $l2
        i32.load offset=24
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=56
        i32.xor
        i32.store offset=56
        local.get $l2
        local.get $l2
        i32.load offset=36
        local.get $l2
        i32.load offset=52
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=20
        i32.xor
        i32.store offset=20
        local.get $l2
        local.get $l2
        i32.load offset=20
        local.get $l2
        i32.load offset=36
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=68
        i32.xor
        i32.store offset=68
        local.get $l2
        local.get $l2
        i32.load offset=68
        local.get $l2
        i32.load offset=20
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=52
        i32.xor
        i32.store offset=52
        local.get $l2
        local.get $l2
        i32.load offset=52
        local.get $l2
        i32.load offset=68
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=36
        i32.xor
        i32.store offset=36
        local.get $l2
        local.get $l2
        i32.load offset=16
        local.get $l2
        i32.load offset=32
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=64
        i32.xor
        i32.store offset=64
        local.get $l2
        local.get $l2
        i32.load offset=64
        local.get $l2
        i32.load offset=16
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=48
        i32.xor
        i32.store offset=48
        local.get $l2
        local.get $l2
        i32.load offset=48
        local.get $l2
        i32.load offset=64
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=32
        i32.xor
        i32.store offset=32
        local.get $l2
        local.get $l2
        i32.load offset=32
        local.get $l2
        i32.load offset=48
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=16
        i32.xor
        i32.store offset=16
        local.get $l2
        local.get $l2
        i32.load offset=76
        local.get $l2
        i32.load offset=64
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=72
        i32.xor
        i32.store offset=72
        local.get $l2
        local.get $l2
        i32.load offset=72
        local.get $l2
        i32.load offset=76
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=68
        i32.xor
        i32.store offset=68
        local.get $l2
        local.get $l2
        i32.load offset=68
        local.get $l2
        i32.load offset=72
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=64
        i32.xor
        i32.store offset=64
        local.get $l2
        local.get $l2
        i32.load offset=64
        local.get $l2
        i32.load offset=68
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=76
        i32.xor
        i32.store offset=76
        local.get $l2
        local.get $l2
        i32.load offset=56
        local.get $l2
        i32.load offset=60
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=52
        i32.xor
        i32.store offset=52
        local.get $l2
        local.get $l2
        i32.load offset=52
        local.get $l2
        i32.load offset=56
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=48
        i32.xor
        i32.store offset=48
        local.get $l2
        local.get $l2
        i32.load offset=48
        local.get $l2
        i32.load offset=52
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=60
        i32.xor
        i32.store offset=60
        local.get $l2
        local.get $l2
        i32.load offset=60
        local.get $l2
        i32.load offset=48
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=56
        i32.xor
        i32.store offset=56
        local.get $l2
        local.get $l2
        i32.load offset=36
        local.get $l2
        i32.load offset=40
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=32
        i32.xor
        i32.store offset=32
        local.get $l2
        local.get $l2
        i32.load offset=32
        local.get $l2
        i32.load offset=36
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=44
        i32.xor
        i32.store offset=44
        local.get $l2
        local.get $l2
        i32.load offset=44
        local.get $l2
        i32.load offset=32
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=40
        i32.xor
        i32.store offset=40
        local.get $l2
        local.get $l2
        i32.load offset=40
        local.get $l2
        i32.load offset=44
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=36
        i32.xor
        i32.store offset=36
        local.get $l2
        local.get $l2
        i32.load offset=16
        local.get $l2
        i32.load offset=20
        i32.add
        i32.const 7
        call $f2
        local.get $l2
        i32.load offset=28
        i32.xor
        i32.store offset=28
        local.get $l2
        local.get $l2
        i32.load offset=28
        local.get $l2
        i32.load offset=16
        i32.add
        i32.const 9
        call $f2
        local.get $l2
        i32.load offset=24
        i32.xor
        i32.store offset=24
        local.get $l2
        local.get $l2
        i32.load offset=24
        local.get $l2
        i32.load offset=28
        i32.add
        i32.const 13
        call $f2
        local.get $l2
        i32.load offset=20
        i32.xor
        i32.store offset=20
        local.get $l2
        local.get $l2
        i32.load offset=20
        local.get $l2
        i32.load offset=24
        i32.add
        i32.const 18
        call $f2
        local.get $l2
        i32.load offset=16
        i32.xor
        i32.store offset=16
        local.get $l2
        local.get $l2
        i32.load offset=12
        i32.const 2
        i32.sub
        i32.store offset=12
        br $L2
      end
    end
    local.get $l2
    i32.load offset=92
    local.get $l2
    i32.load offset=76
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 4
    i32.add
    local.get $l2
    i32.load offset=56
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 8
    i32.add
    local.get $l2
    i32.load offset=36
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 12
    i32.add
    local.get $l2
    i32.load offset=16
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 16
    i32.add
    local.get $l2
    i32.load offset=52
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 20
    i32.add
    local.get $l2
    i32.load offset=48
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 24
    i32.add
    local.get $l2
    i32.load offset=44
    call $f3
    local.get $l2
    i32.load offset=92
    i32.const 28
    i32.add
    local.get $l2
    i32.load offset=40
    call $f3
    local.get $l2
    i32.const 96
    i32.add
    global.set $g0
    i32.const 0
    return)
  (func $f1 (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    local.get $p0
    i32.store offset=12
    local.get $l1
    i32.const 8
    i32.add
    local.tee $l2
    local.get $l1
    i32.load offset=12
    local.tee $p0
    i32.load8_u
    local.get $p0
    i32.load8_u offset=1
    i32.const 8
    i32.shl
    i32.or
    local.get $p0
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    local.get $p0
    i32.load8_u offset=3
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee $p0
    i32.store8
    local.get $l2
    local.get $p0
    i32.const 8
    i32.shr_u
    i32.store8 offset=1
    local.get $l2
    local.get $p0
    i32.const 16
    i32.shr_u
    i32.store8 offset=2
    local.get $l2
    local.get $p0
    i32.const 24
    i32.shr_u
    i32.store8 offset=3
    local.get $l1
    i32.load offset=8
    return)
  (func $f2 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    local.get $p0
    i32.store offset=12
    local.get $l2
    local.get $p1
    i32.store offset=8
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=8
    i32.shl
    local.get $l2
    i32.load offset=12
    i32.const 32
    local.get $l2
    i32.load offset=8
    i32.sub
    i32.shr_u
    i32.or
    return)
  (func $f3 (type $t3) (param $p0 i32) (param $p1 i32)
    (local $l2 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    local.get $p0
    i32.store offset=12
    local.get $l2
    local.get $p1
    i32.store offset=8
    local.get $l2
    i32.load offset=12
    local.tee $p1
    local.get $l2
    i32.const 8
    i32.add
    local.tee $p0
    i32.load8_u
    local.get $p0
    i32.load8_u offset=1
    i32.const 8
    i32.shl
    i32.or
    local.get $p0
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    local.get $p0
    i32.load8_u offset=3
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee $p0
    i32.store8
    local.get $p1
    local.get $p0
    i32.const 8
    i32.shr_u
    i32.store8 offset=1
    local.get $p1
    local.get $p0
    i32.const 16
    i32.shr_u
    i32.store8 offset=2
    local.get $p1
    local.get $p0
    i32.const 24
    i32.shr_u
    i32.store8 offset=3)
  (func $entry (type $t0) (param $p0 i32) (result i32)
    i32.const 384
    i32.const 256
    call $f0
    if $I0 (result i32)
      i32.const -1
    else
      i32.const -3
      i32.const 1234567789
      i32.const 320
      i32.const 288
      call $f0
      select
    end
    return)
  (func $stackSave (type $t2) (result i32)
    global.get $g0
    return)
  (func $stackRestore (type $t4) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $stackAlloc (type $t0) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0
    return)
  (func $__errno_location (type $t2) (result i32)
    i32.const 416
    return)
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 8624))
  (global $g1 (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func $__errno_location))
  (export "stackSave" (func $stackSave))
  (export "stackRestore" (func $stackRestore))
  (export "stackAlloc" (func $stackAlloc))
  (data $d0 (i32.const 256) "J]\9d[\a4\ce-\e1r\8e;\f4\805\0f%\e0~!\c9G\d1\9e3v\f0\9b<\1e\16\17B\1b'Uds\e9\85\d4b\cdQ\19z\9aF\c7`\09T\9e\acdt\f2\06\c4\ee\08D\f6\83\89iin\e9U\b6+s\cdb\bd\a8u\fcs\d6expand 32-byte k"))
