(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32) (result i32)))
  (func (;0;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    local.get 1
    i32.xor
    local.tee 0
    i32.const 4095
    i32.and
    call 3
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 4095
    i32.and
    call 3
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 4095
    i32.and
    call 3
    i32.const 16
    i32.shl
    i32.or
    local.get 0
    i32.const 8
    i32.shl
    local.get 0
    i32.const 24
    i32.shr_s
    i32.or
    i32.const 4095
    i32.and
    call 3
    i32.const 24
    i32.shl
    i32.or
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    local.set 3
    i32.const 0
    local.set 0
    local.get 2
    i32.const 8
    i32.add
    local.tee 4
    i32.const 0
    i32.store
    i32.const -2147483648
    local.set 1
    loop  ;; label = @1
      local.get 0
      i32.const 32
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.load
        local.get 0
        i32.const 256
        i32.add
        i32.load8_u
        i32.shr_u
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 1
          local.get 5
          i32.or
          local.tee 5
          i32.store
        end
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 1
        i32.const 1
        i32.shr_s
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 2
    i32.load offset=8
    local.set 0
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;1;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 16
    local.set 3
    loop (result i32)  ;; label = @1
      local.get 3
      if (result i32)  ;; label = @2
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        i32.const 0
        local.get 1
        i32.const 1
        i32.and
        i32.sub
        local.get 0
        i32.and
        local.get 4
        i32.xor
        local.set 4
        local.get 1
        i32.const 16
        i32.shl
        i32.const 17
        i32.shr_s
        local.set 1
        local.get 0
        i32.const 1
        i32.shl
        local.get 2
        i32.const 0
        local.get 0
        i32.const 17
        i32.shl
        i32.const 16
        i32.shr_s
        i32.const 255
        i32.gt_s
        select
        i32.xor
        local.set 0
        br 1 (;@1;)
      else
        local.get 4
        i32.const 16
        i32.shl
        i32.const 16
        i32.shr_s
      end
    end
    return)
  (func (;2;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    local.set 2
    i32.const 452
    i32.load
    local.set 1
    i32.const 448
    i32.load
    local.set 3
    loop  ;; label = @1
      local.get 4
      i32.const 15
      i32.le_u
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.get 1
        i32.store
        local.get 2
        i32.const 12
        i32.add
        local.get 1
        i32.const 12
        i32.shl
        local.get 1
        i32.const 20
        i32.shr_s
        i32.or
        local.tee 1
        i32.store
        local.get 2
        i32.const 4
        i32.add
        local.get 3
        i32.const 12
        i32.shl
        local.get 3
        i32.const 20
        i32.shr_s
        i32.or
        local.tee 3
        i32.store
        local.get 1
        i32.const 13
        i32.shl
        local.get 1
        i32.const 19
        i32.shr_s
        i32.or
        local.set 1
        local.get 3
        i32.const 13
        i32.shl
        local.get 3
        i32.const 19
        i32.shr_s
        i32.or
        local.set 3
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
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
        local.get 5
        local.set 2
        i32.const 0
        local.set 3
        i32.const 476
        i32.load
        local.set 1
        i32.const 472
        i32.load
        local.set 4
        loop  ;; label = @3
          local.get 3
          i32.const 15
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.load
            call 0
            local.get 4
            i32.xor
            local.tee 4
            local.get 2
            i32.const 4
            i32.add
            i32.load
            call 0
            local.get 1
            i32.xor
            local.set 1
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 3
            i32.const 2
            i32.add
            local.set 3
            br 1 (;@3;)
          end
        end
        i32.const 476
        local.get 4
        i32.store
        i32.const 472
        local.get 1
        i32.store
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        br 1 (;@1;)
      else
        local.get 5
        i32.const -64
        i32.sub
        global.set 0
        i32.const 0
        drop
      end
      i32.const 1234567890
    end
    drop
    i32.const 1234567890
    return)
  (func (;3;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 12
    i32.and
    local.get 0
    i32.const 3
    i32.and
    i32.or
    local.tee 1
    i32.const 17
    i32.mul
    i32.const -1
    i32.xor
    local.get 0
    i32.const 2
    i32.shr_u
    i32.add
    i32.const 255
    i32.and
    local.set 0
    local.get 1
    i32.const 2
    i32.shl
    local.tee 1
    i32.const 322
    i32.add
    i32.load16_s
    local.set 2
    local.get 1
    i32.const 320
    i32.add
    i32.load16_s
    local.set 4
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      i32.const 16
      local.set 3
      i32.const 1
      local.set 1
      loop  ;; label = @2
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 16
          i32.shl
          i32.const 16
          i32.shr_s
          local.get 0
          i32.const 16
          i32.shl
          i32.const 16
          i32.shr_s
          local.get 4
          call 1
        else
          local.get 1
        end
        local.set 1
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        local.get 2
        i32.const 16
        i32.shl
        i32.const 17
        i32.shr_s
        local.set 2
        local.get 0
        i32.const 16
        i32.shl
        i32.const 16
        i32.shr_s
        local.tee 0
        local.get 0
        local.get 4
        call 1
        local.set 0
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 1
    i32.const 16
    i32.shl
    i32.const 16
    i32.shr_s
    return)
  (memory (;0;) 1)
  (global (;0;) (mut i32) (i32.const 512))
  (global (;1;) i32 (i32.const 448))
  (global (;2;) i32 (i32.const 472))
  (global (;3;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 2))
  (export "in_key" (global 1))
  (export "in" (global 2))
  (data (;0;) (i32.const 256) "\1f\17\0f\07\1e\16\0e\06\1d\15\0d\05\1c\14\0c\04\1b\13\0b\03\1a\12\0a\02\19\11\09\01\18\10\08")
  (data (;1;) (i32.const 320) "w\01\1f\00{\01\1f\00\87\01\1f\00\8b\01\1f\00\8d\01\1f\00\9f\01\1f\00\a3\01\1f\00\a9\01\1f\00\b1\01\1f\00\bd\01\1f\00\c3\01\1f\00\cf\01\1f\00\d7\01\1f\00\dd\01\1f\00\e7\01\1f\00\f3\01\1f")
  (data (;2;) (i32.const 448) "\01#Eg\89\ab\cd\ef")
  (data (;3;) (i32.const 472) "\01#Eg\89\ab\cd\e7"))
