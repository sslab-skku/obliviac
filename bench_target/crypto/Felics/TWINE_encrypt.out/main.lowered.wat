(module
  (type (;0;) (func (param i32) (result i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 3
    global.set 0
    global.get 0
    i32.const 32
    i32.sub
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.const 20
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.set 5
        i32.const 384
        local.set 20
        local.get 2
        i32.load8_u offset=18
        local.set 1
        local.get 2
        i32.load8_u offset=17
        local.set 6
        local.get 2
        i32.load8_u offset=12
        local.set 12
        local.get 2
        i32.load8_u offset=11
        local.set 13
        local.get 2
        i32.load8_u offset=10
        local.set 7
        local.get 2
        i32.load8_u offset=9
        local.set 15
        local.get 2
        i32.load8_u offset=8
        local.set 25
        local.get 2
        i32.load8_u offset=5
        local.set 26
        local.get 2
        i32.load8_u offset=2
        local.set 16
        local.get 2
        i32.load8_u offset=19
        local.set 27
        local.get 2
        i32.load8_u offset=7
        local.set 28
        local.get 2
        i32.load8_u
        local.set 21
        local.get 2
        i32.load8_u offset=16
        local.set 17
        local.get 2
        i32.load8_u offset=15
        local.set 4
        local.get 2
        i32.load8_u offset=14
        local.set 8
        local.get 2
        i32.load8_u offset=13
        local.set 9
        local.get 2
        i32.load8_u offset=6
        local.set 10
        local.get 2
        i32.load8_u offset=4
        local.set 18
        local.get 2
        i32.load8_u offset=3
        local.set 11
        local.get 2
        i32.load8_u offset=1
        local.set 19
        loop  ;; label = @3
          local.get 26
          local.set 14
          local.get 25
          local.set 22
          local.get 15
          local.set 26
          local.get 12
          local.set 25
          local.get 5
          i32.const 280
          i32.ne
          if  ;; label = @4
            local.get 7
            local.set 2
            local.get 13
            local.set 12
            local.get 6
            local.set 23
            local.get 1
            local.set 24
            local.get 3
            local.get 5
            i32.add
            local.tee 1
            local.get 19
            i32.store8
            local.get 1
            i32.const 7
            i32.add
            local.get 17
            i32.store8
            local.get 1
            i32.const 6
            i32.add
            local.get 4
            i32.store8
            local.get 1
            i32.const 5
            i32.add
            local.get 8
            i32.store8
            local.get 1
            i32.const 4
            i32.add
            local.get 9
            i32.store8
            local.get 1
            i32.const 3
            i32.add
            local.get 10
            i32.store8
            local.get 1
            i32.const 2
            i32.add
            local.get 18
            i32.store8
            local.get 1
            i32.const 1
            i32.add
            local.get 11
            i32.store8
            local.get 5
            i32.const 8
            i32.add
            local.set 5
            local.get 21
            i32.const 255
            i32.and
            local.set 29
            local.get 27
            local.get 20
            i32.load8_u
            local.tee 1
            i32.const 7
            i32.and
            i32.xor
            local.set 30
            local.get 1
            i32.const 3
            i32.shr_u
            local.get 28
            i32.xor
            local.set 31
            local.get 20
            i32.const 1
            i32.add
            local.set 20
            local.get 11
            local.set 1
            local.get 16
            local.set 6
            local.get 4
            local.set 13
            local.get 8
            local.set 7
            local.get 9
            local.set 15
            local.get 10
            local.set 16
            local.get 21
            local.set 27
            local.get 12
            local.set 28
            local.get 17
            local.tee 12
            i32.const 255
            i32.and
            i32.const 320
            i32.add
            i32.load8_u
            local.get 18
            i32.xor
            local.set 21
            local.get 29
            i32.const 320
            i32.add
            i32.load8_u
            local.get 19
            i32.xor
            local.set 17
            local.get 30
            local.set 4
            local.get 24
            local.set 8
            local.get 23
            local.set 9
            local.get 2
            local.set 10
            local.get 22
            local.set 18
            local.get 31
            local.set 11
            local.get 14
            local.set 19
            br 1 (;@3;)
          end
        end
        local.get 3
        local.get 17
        i32.store8 offset=287
        local.get 3
        local.get 4
        i32.store8 offset=286
        local.get 3
        local.get 8
        i32.store8 offset=285
        local.get 3
        local.get 9
        i32.store8 offset=284
        local.get 3
        local.get 10
        i32.store8 offset=283
        local.get 3
        local.get 18
        i32.store8 offset=282
        local.get 3
        local.get 11
        i32.store8 offset=281
        local.get 3
        local.get 19
        i32.store8 offset=280
      else
        local.get 1
        local.get 2
        i32.add
        local.get 1
        i32.const 1
        i32.shr_u
        i32.const 2147483646
        i32.and
        i32.const 432
        i32.add
        i32.load16_u
        local.get 5
        i32.const 12
        i32.and
        i32.shr_u
        i32.const 15
        i32.and
        i32.store8
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.set 0
    loop (result i32)  ;; label = @1
      local.get 0
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 140
          i32.ne
          if  ;; label = @4
            i32.const 464
            i32.const 464
            i32.load8_u
            local.tee 8
            local.get 1
            local.get 3
            i32.add
            local.tee 4
            i32.load8_u
            i32.xor
            i32.const 15
            i32.and
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 8
            i32.xor
            local.tee 16
            i32.store8
            i32.const 465
            i32.const 465
            i32.load8_u
            local.tee 9
            i32.const 15
            i32.and
            local.get 4
            i32.load8_u
            i32.const 4
            i32.shr_u
            i32.xor
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 9
            i32.xor
            local.tee 2
            i32.store8
            i32.const 466
            i32.const 466
            i32.load8_u
            local.tee 10
            local.get 4
            i32.const 1
            i32.add
            local.tee 6
            i32.load8_u
            i32.xor
            i32.const 15
            i32.and
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 10
            i32.xor
            local.tee 12
            i32.store8
            i32.const 467
            i32.const 467
            i32.load8_u
            local.tee 11
            i32.const 15
            i32.and
            local.get 6
            i32.load8_u
            i32.const 4
            i32.shr_u
            i32.xor
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 11
            i32.xor
            local.tee 23
            i32.store8
            i32.const 468
            i32.const 468
            i32.load8_u
            local.tee 6
            local.get 4
            i32.const 2
            i32.add
            local.tee 7
            i32.load8_u
            i32.xor
            i32.const 15
            i32.and
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 6
            i32.xor
            local.tee 24
            i32.store8
            i32.const 469
            i32.const 469
            i32.load8_u
            local.tee 13
            i32.const 15
            i32.and
            local.get 7
            i32.load8_u
            i32.const 4
            i32.shr_u
            i32.xor
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 13
            i32.xor
            local.tee 15
            i32.store8
            i32.const 470
            i32.const 470
            i32.load8_u
            local.tee 7
            local.get 4
            i32.const 3
            i32.add
            local.tee 14
            i32.load8_u
            i32.xor
            i32.const 15
            i32.and
            i32.const 256
            i32.add
            i32.load8_u
            i32.const 4
            i32.shl
            local.get 7
            i32.xor
            local.tee 22
            i32.store8
            i32.const 471
            i32.load8_u
            local.tee 4
            i32.const 15
            i32.and
            local.get 14
            i32.load8_u
            i32.const 4
            i32.shr_u
            i32.xor
            i32.const 256
            i32.add
            i32.load8_u
            local.set 14
            i32.const 464
            local.get 9
            i32.const 4
            i32.shl
            local.get 16
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 465
            local.get 11
            i32.const 4
            i32.shl
            local.get 15
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 470
            local.get 6
            i32.const 4
            i32.shl
            local.get 12
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 469
            local.get 4
            i32.const 4
            i32.shl
            local.get 22
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 468
            local.get 13
            i32.const 4
            i32.shl
            local.get 23
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 467
            local.get 10
            i32.const 4
            i32.shl
            local.get 24
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 471
            local.get 7
            i32.const 4
            i32.shl
            local.get 4
            local.get 14
            i32.const 4
            i32.shl
            i32.xor
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            i32.const 466
            local.get 8
            i32.const 4
            i32.shl
            local.get 2
            i32.const 24
            i32.shl
            i32.const 28
            i32.shr_u
            i32.or
            i32.store8
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        i32.const 464
        i32.const 464
        i32.load8_u
        local.tee 1
        local.get 3
        i32.load8_u offset=140
        i32.xor
        i32.const 15
        i32.and
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 465
        i32.const 465
        i32.load8_u
        local.tee 1
        i32.const 15
        i32.and
        local.get 3
        i32.load8_u offset=140
        i32.const 4
        i32.shr_u
        i32.xor
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 466
        i32.const 466
        i32.load8_u
        local.tee 1
        local.get 3
        i32.load8_u offset=141
        i32.xor
        i32.const 15
        i32.and
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 467
        i32.const 467
        i32.load8_u
        local.tee 1
        i32.const 15
        i32.and
        local.get 3
        i32.load8_u offset=141
        i32.const 4
        i32.shr_u
        i32.xor
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 468
        i32.const 468
        i32.load8_u
        local.tee 1
        local.get 3
        i32.load8_u offset=142
        i32.xor
        i32.const 15
        i32.and
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 469
        i32.const 469
        i32.load8_u
        local.tee 1
        i32.const 15
        i32.and
        local.get 3
        i32.load8_u offset=142
        i32.const 4
        i32.shr_u
        i32.xor
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 470
        i32.const 470
        i32.load8_u
        local.tee 1
        local.get 3
        i32.load8_u offset=143
        i32.xor
        i32.const 15
        i32.and
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        i32.const 471
        i32.const 471
        i32.load8_u
        local.tee 1
        i32.const 15
        i32.and
        local.get 3
        i32.load8_u offset=143
        i32.const 4
        i32.shr_u
        i32.xor
        i32.const 256
        i32.add
        i32.load8_u
        i32.const 4
        i32.shl
        local.get 1
        i32.xor
        i32.store8
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        br 1 (;@1;)
      else
        local.get 3
        i32.const 288
        i32.add
        global.set 0
        i32.const 0
        drop
      end
      i32.const 1234567890
    end
    drop
    i32.const 1234567890
    return)
  (memory (;0;) 1)
  (global (;0;) (mut i32) (i32.const 560))
  (global (;1;) i32 (i32.const 432))
  (global (;2;) i32 (i32.const 464))
  (global (;3;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "in_key" (global 1))
  (export "in" (global 2))
  (data (;0;) (i32.const 256) "\0c\00\0f\0a\02\0b\09\05\08\03\0d\07\01\0e\06\04")
  (data (;1;) (i32.const 320) "\0c\00\0f\0a\02\0b\09\05\08\03\0d\07\01\0e\06\04")
  (data (;2;) (i32.const 384) "\01\02\04\08\10 \03\06\0c\180#\05\0a\14(\13&\0f\1e<;5)\11\22\07\0e\1c83%\09\12$")
  (data (;3;) (i32.const 433) "\01")
  (data (;4;) (i32.const 464) "\01"))
