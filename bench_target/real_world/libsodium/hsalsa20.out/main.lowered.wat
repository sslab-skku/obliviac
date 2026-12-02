(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (type (;2;) (func (result i32)))
  (type (;3;) (func (param i32 i32)))
  (type (;4;) (func (param i32)))
  (func (;0;) (type 1) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 352
    i32.store offset=92
    local.get 2
    local.get 0
    i32.store offset=88
    local.get 2
    local.get 1
    i32.store offset=84
    local.get 2
    i32.const 336
    i32.store offset=80
    block  ;; label = @1
      local.get 2
      i32.load offset=80
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1634760805
        i32.store offset=76
        local.get 2
        i32.const 857760878
        i32.store offset=56
        local.get 2
        i32.const 2036477234
        i32.store offset=36
        local.get 2
        i32.const 1797285236
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load offset=80
      call 1
      i32.store offset=76
      local.get 2
      local.get 2
      i32.load offset=80
      i32.const 4
      i32.add
      call 1
      i32.store offset=56
      local.get 2
      local.get 2
      i32.load offset=80
      i32.const 8
      i32.add
      call 1
      i32.store offset=36
      local.get 2
      local.get 2
      i32.load offset=80
      i32.const 12
      i32.add
      call 1
      i32.store offset=16
    end
    local.get 2
    local.get 2
    i32.load offset=84
    call 1
    i32.store offset=72
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 4
    i32.add
    call 1
    i32.store offset=68
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 8
    i32.add
    call 1
    i32.store offset=64
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 12
    i32.add
    call 1
    i32.store offset=60
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 16
    i32.add
    call 1
    i32.store offset=32
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 20
    i32.add
    call 1
    i32.store offset=28
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 24
    i32.add
    call 1
    i32.store offset=24
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 28
    i32.add
    call 1
    i32.store offset=20
    local.get 2
    local.get 2
    i32.load offset=88
    call 1
    i32.store offset=52
    local.get 2
    local.get 2
    i32.load offset=88
    i32.const 4
    i32.add
    call 1
    i32.store offset=48
    local.get 2
    local.get 2
    i32.load offset=88
    i32.const 8
    i32.add
    call 1
    i32.store offset=44
    local.get 2
    local.get 2
    i32.load offset=88
    i32.const 12
    i32.add
    call 1
    i32.store offset=40
    local.get 2
    i32.const 20
    i32.store offset=12
    loop  ;; label = @1
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load offset=76
        local.get 2
        i32.load offset=28
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=60
        i32.xor
        i32.store offset=60
        local.get 2
        local.get 2
        i32.load offset=60
        local.get 2
        i32.load offset=76
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=44
        i32.xor
        i32.store offset=44
        local.get 2
        local.get 2
        i32.load offset=44
        local.get 2
        i32.load offset=60
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=28
        i32.xor
        i32.store offset=28
        local.get 2
        local.get 2
        i32.load offset=28
        local.get 2
        i32.load offset=44
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=76
        i32.xor
        i32.store offset=76
        local.get 2
        local.get 2
        i32.load offset=56
        local.get 2
        i32.load offset=72
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=40
        i32.xor
        i32.store offset=40
        local.get 2
        local.get 2
        i32.load offset=40
        local.get 2
        i32.load offset=56
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=24
        i32.xor
        i32.store offset=24
        local.get 2
        local.get 2
        i32.load offset=24
        local.get 2
        i32.load offset=40
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=72
        i32.xor
        i32.store offset=72
        local.get 2
        local.get 2
        i32.load offset=72
        local.get 2
        i32.load offset=24
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=56
        i32.xor
        i32.store offset=56
        local.get 2
        local.get 2
        i32.load offset=36
        local.get 2
        i32.load offset=52
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=20
        i32.xor
        i32.store offset=20
        local.get 2
        local.get 2
        i32.load offset=20
        local.get 2
        i32.load offset=36
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=68
        i32.xor
        i32.store offset=68
        local.get 2
        local.get 2
        i32.load offset=68
        local.get 2
        i32.load offset=20
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=52
        i32.xor
        i32.store offset=52
        local.get 2
        local.get 2
        i32.load offset=52
        local.get 2
        i32.load offset=68
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=36
        i32.xor
        i32.store offset=36
        local.get 2
        local.get 2
        i32.load offset=16
        local.get 2
        i32.load offset=32
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=64
        i32.xor
        i32.store offset=64
        local.get 2
        local.get 2
        i32.load offset=64
        local.get 2
        i32.load offset=16
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=48
        i32.xor
        i32.store offset=48
        local.get 2
        local.get 2
        i32.load offset=48
        local.get 2
        i32.load offset=64
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=32
        i32.xor
        i32.store offset=32
        local.get 2
        local.get 2
        i32.load offset=32
        local.get 2
        i32.load offset=48
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=16
        i32.xor
        i32.store offset=16
        local.get 2
        local.get 2
        i32.load offset=76
        local.get 2
        i32.load offset=64
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=72
        i32.xor
        i32.store offset=72
        local.get 2
        local.get 2
        i32.load offset=72
        local.get 2
        i32.load offset=76
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=68
        i32.xor
        i32.store offset=68
        local.get 2
        local.get 2
        i32.load offset=68
        local.get 2
        i32.load offset=72
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=64
        i32.xor
        i32.store offset=64
        local.get 2
        local.get 2
        i32.load offset=64
        local.get 2
        i32.load offset=68
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=76
        i32.xor
        i32.store offset=76
        local.get 2
        local.get 2
        i32.load offset=56
        local.get 2
        i32.load offset=60
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=52
        i32.xor
        i32.store offset=52
        local.get 2
        local.get 2
        i32.load offset=52
        local.get 2
        i32.load offset=56
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=48
        i32.xor
        i32.store offset=48
        local.get 2
        local.get 2
        i32.load offset=48
        local.get 2
        i32.load offset=52
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=60
        i32.xor
        i32.store offset=60
        local.get 2
        local.get 2
        i32.load offset=60
        local.get 2
        i32.load offset=48
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=56
        i32.xor
        i32.store offset=56
        local.get 2
        local.get 2
        i32.load offset=36
        local.get 2
        i32.load offset=40
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=32
        i32.xor
        i32.store offset=32
        local.get 2
        local.get 2
        i32.load offset=32
        local.get 2
        i32.load offset=36
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=44
        i32.xor
        i32.store offset=44
        local.get 2
        local.get 2
        i32.load offset=44
        local.get 2
        i32.load offset=32
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=40
        i32.xor
        i32.store offset=40
        local.get 2
        local.get 2
        i32.load offset=40
        local.get 2
        i32.load offset=44
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=36
        i32.xor
        i32.store offset=36
        local.get 2
        local.get 2
        i32.load offset=16
        local.get 2
        i32.load offset=20
        i32.add
        i32.const 7
        call 2
        local.get 2
        i32.load offset=28
        i32.xor
        i32.store offset=28
        local.get 2
        local.get 2
        i32.load offset=28
        local.get 2
        i32.load offset=16
        i32.add
        i32.const 9
        call 2
        local.get 2
        i32.load offset=24
        i32.xor
        i32.store offset=24
        local.get 2
        local.get 2
        i32.load offset=24
        local.get 2
        i32.load offset=28
        i32.add
        i32.const 13
        call 2
        local.get 2
        i32.load offset=20
        i32.xor
        i32.store offset=20
        local.get 2
        local.get 2
        i32.load offset=20
        local.get 2
        i32.load offset=24
        i32.add
        i32.const 18
        call 2
        local.get 2
        i32.load offset=16
        i32.xor
        i32.store offset=16
        local.get 2
        local.get 2
        i32.load offset=12
        i32.const 2
        i32.sub
        i32.store offset=12
        br 1 (;@1;)
      end
    end
    local.get 2
    i32.load offset=92
    local.get 2
    i32.load offset=76
    call 3
    local.get 2
    i32.load offset=92
    i32.const 4
    i32.add
    local.get 2
    i32.load offset=56
    call 3
    local.get 2
    i32.load offset=92
    i32.const 8
    i32.add
    local.get 2
    i32.load offset=36
    call 3
    local.get 2
    i32.load offset=92
    i32.const 12
    i32.add
    local.get 2
    i32.load offset=16
    call 3
    local.get 2
    i32.load offset=92
    i32.const 16
    i32.add
    local.get 2
    i32.load offset=52
    call 3
    local.get 2
    i32.load offset=92
    i32.const 20
    i32.add
    local.get 2
    i32.load offset=48
    call 3
    local.get 2
    i32.load offset=92
    i32.const 24
    i32.add
    local.get 2
    i32.load offset=44
    call 3
    local.get 2
    i32.load offset=92
    i32.const 28
    i32.add
    local.get 2
    i32.load offset=40
    call 3
    local.get 2
    i32.const 96
    i32.add
    global.set 0
    i32.const 0
    return)
  (func (;1;) (type 0) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    local.get 0
    i32.store offset=12
    local.get 1
    i32.const 8
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=12
    local.tee 0
    i32.load8_u
    local.get 0
    i32.load8_u offset=1
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    local.get 0
    i32.load8_u offset=3
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 0
    i32.store8
    local.get 2
    local.get 0
    i32.const 8
    i32.shr_u
    i32.store8 offset=1
    local.get 2
    local.get 0
    i32.const 16
    i32.shr_u
    i32.store8 offset=2
    local.get 2
    local.get 0
    i32.const 24
    i32.shr_u
    i32.store8 offset=3
    local.get 1
    i32.load offset=8
    return)
  (func (;2;) (type 1) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    local.get 0
    i32.store offset=12
    local.get 2
    local.get 1
    i32.store offset=8
    local.get 2
    i32.load offset=12
    local.get 2
    i32.load offset=8
    i32.shl
    local.get 2
    i32.load offset=12
    i32.const 32
    local.get 2
    i32.load offset=8
    i32.sub
    i32.shr_u
    i32.or
    return)
  (func (;3;) (type 3) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    local.get 0
    i32.store offset=12
    local.get 2
    local.get 1
    i32.store offset=8
    local.get 2
    i32.load offset=12
    local.tee 1
    local.get 2
    i32.const 8
    i32.add
    local.tee 0
    i32.load8_u
    local.get 0
    i32.load8_u offset=1
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    local.get 0
    i32.load8_u offset=3
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 0
    i32.store8
    local.get 1
    local.get 0
    i32.const 8
    i32.shr_u
    i32.store8 offset=1
    local.get 1
    local.get 0
    i32.const 16
    i32.shr_u
    i32.store8 offset=2
    local.get 1
    local.get 0
    i32.const 24
    i32.shr_u
    i32.store8 offset=3)
  (func (;4;) (type 0) (param i32) (result i32)
    i32.const 384
    i32.const 256
    call 0
    if (result i32)  ;; label = @1
      i32.const -1
    else
      i32.const -3
      i32.const 1234567789
      i32.const 320
      i32.const 288
      call 0
      select
    end
    return)
  (func (;5;) (type 2) (result i32)
    global.get 0
    return)
  (func (;6;) (type 4) (param i32)
    local.get 0
    global.set 0)
  (func (;7;) (type 0) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0
    return)
  (func (;8;) (type 2) (result i32)
    i32.const 416
    return)
  (table (;0;) 1 1 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 8624))
  (global (;1;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 4))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 8))
  (export "stackSave" (func 5))
  (export "stackRestore" (func 6))
  (export "stackAlloc" (func 7))
  (data (;0;) (i32.const 256) "J]\9d[\a4\ce-\e1r\8e;\f4\805\0f%\e0~!\c9G\d1\9e3v\f0\9b<\1e\16\17B\1b'Uds\e9\85\d4b\cdQ\19z\9aF\c7`\09T\9e\acdt\f2\06\c4\ee\08D\f6\83\89iin\e9U\b6+s\cdb\bd\a8u\fcs\d6expand 32-byte k"))
