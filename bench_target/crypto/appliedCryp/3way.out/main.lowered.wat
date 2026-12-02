(module
  (type (;0;) (func (param i32)))
  (type (;1;) (func (param i32 i32)))
  (type (;2;) (func (param i32) (result i32)))
  (func (;0;) (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    i32.const 16
    i32.shr_s
    local.set 4
    local.get 0
    local.get 1
    i32.const 8
    i32.shl
    local.tee 13
    local.get 1
    i32.const 16
    i32.shl
    local.tee 10
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 16
    i32.shl
    local.tee 6
    local.get 0
    i32.load
    local.tee 3
    i32.const 16
    i32.shr_s
    local.tee 7
    local.get 3
    i32.const 16
    i32.shl
    local.tee 8
    i32.xor
    local.get 3
    i32.const 24
    i32.shr_s
    local.tee 5
    i32.xor
    local.get 1
    i32.xor
    i32.xor
    local.get 2
    i32.const 8
    i32.shl
    local.tee 11
    i32.xor
    local.get 2
    i32.const 8
    i32.shr_s
    i32.xor
    local.get 2
    i32.const 16
    i32.shr_s
    local.tee 9
    i32.xor
    local.get 2
    i32.const 24
    i32.shr_s
    local.tee 12
    i32.xor
    i32.xor
    local.get 1
    i32.const 24
    i32.shl
    i32.xor
    i32.xor
    i32.xor
    i32.store offset=8
    local.get 0
    local.get 1
    i32.const 24
    i32.shr_s
    local.tee 14
    local.get 5
    local.get 3
    i32.const 8
    i32.shl
    local.tee 5
    local.get 2
    local.get 8
    i32.xor
    i32.xor
    local.get 3
    i32.const 8
    i32.shr_s
    i32.xor
    local.get 7
    i32.xor
    i32.xor
    local.get 9
    i32.xor
    local.get 2
    i32.const 24
    i32.shl
    i32.xor
    local.get 6
    i32.xor
    local.get 11
    i32.xor
    local.get 10
    i32.xor
    local.get 4
    i32.xor
    i32.xor
    i32.store offset=4
    local.get 0
    local.get 3
    local.get 7
    i32.xor
    local.get 3
    i32.const 24
    i32.shl
    i32.xor
    local.get 8
    i32.xor
    local.get 5
    i32.xor
    local.get 6
    i32.xor
    local.get 9
    i32.xor
    local.get 12
    i32.xor
    local.get 10
    i32.xor
    local.get 13
    i32.xor
    local.get 1
    i32.const 8
    i32.shr_s
    i32.xor
    local.get 4
    i32.xor
    local.get 14
    i32.xor
    i32.store)
  (func (;1;) (type 1) (param i32 i32)
    (local i32 i32)
    loop  ;; label = @1
      local.get 2
      i32.const 48
      i32.ne
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        local.get 0
        i32.store
        local.get 0
        i32.const 1
        i32.shl
        local.tee 3
        i32.const 69649
        i32.xor
        local.get 3
        local.get 0
        i32.const 32768
        i32.and
        select
        local.set 0
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end)
  (func (;2;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 10
    global.set 0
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
        local.set 2
        i32.const 0
        local.set 4
        i32.const 0
        local.set 5
        local.get 10
        i32.const 8
        i32.add
        local.tee 3
        i32.const 256
        i32.load
        local.tee 1
        i32.store offset=12
        local.get 3
        local.get 1
        i32.store
        local.get 3
        i32.const 16
        i32.add
        i32.const 260
        i32.load
        local.tee 1
        i32.store
        local.get 3
        local.get 1
        i32.store offset=4
        local.get 3
        i32.const 20
        i32.add
        i32.const 264
        i32.load
        local.tee 1
        i32.store
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 3
        i32.const 12
        i32.add
        local.tee 1
        call 0
        local.get 1
        i32.load offset=8
        local.set 6
        local.get 1
        i32.load offset=4
        local.set 7
        local.get 1
        i32.load
        local.set 8
        i32.const 32
        local.set 9
        loop  ;; label = @3
          local.get 9
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.and
            local.get 5
            i32.const 1
            i32.shl
            i32.or
            local.set 5
            local.get 7
            i32.const 1
            i32.and
            local.get 4
            i32.const 1
            i32.shl
            i32.or
            local.set 4
            local.get 8
            i32.const 1
            i32.and
            local.get 2
            i32.const 1
            i32.shl
            i32.or
            local.set 2
            local.get 9
            i32.const 1
            i32.sub
            local.set 9
            local.get 6
            i32.const 1
            i32.shr_s
            local.set 6
            local.get 7
            i32.const 1
            i32.shr_s
            local.set 7
            local.get 8
            i32.const 1
            i32.shr_s
            local.set 8
            br 1 (;@3;)
          end
        end
        local.get 1
        local.get 2
        i32.store offset=8
        local.get 1
        local.get 4
        i32.store offset=4
        local.get 1
        local.get 5
        i32.store
        i32.const 2827
        local.get 3
        i32.const 24
        i32.add
        local.tee 6
        call 1
        i32.const 45489
        local.get 3
        i32.const 72
        i32.add
        call 1
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 2
          local.get 1
          i32.const 44
          i32.ne
          if  ;; label = @4
            i32.const 320
            i32.const 320
            i32.load
            local.get 2
            local.get 1
            local.get 6
            i32.add
            local.tee 4
            i32.load
            i32.const 16
            i32.shl
            i32.xor
            i32.xor
            i32.store
            i32.const 324
            i32.const 324
            i32.load
            local.get 3
            i32.load offset=4
            i32.xor
            i32.store
            i32.const 328
            i32.const 328
            i32.load
            local.get 4
            i32.load
            local.get 3
            i32.load offset=8
            i32.xor
            i32.xor
            i32.store
            i32.const 320
            call 0
            i32.const 320
            i32.const 320
            i32.load
            local.tee 2
            i32.const 10
            i32.shr_s
            local.get 2
            i32.const 22
            i32.shl
            i32.xor
            i32.store
            i32.const 328
            i32.const 328
            i32.load
            local.tee 2
            i32.const 1
            i32.shl
            local.get 2
            i32.const 31
            i32.shr_s
            i32.xor
            i32.store
            i32.const 328
            i32.const 328
            i32.load
            local.tee 2
            i32.const 320
            i32.load
            local.tee 4
            i32.const 324
            i32.load
            local.tee 5
            i32.const -1
            i32.xor
            i32.or
            i32.xor
            i32.store
            i32.const 324
            local.get 5
            local.get 2
            local.get 4
            i32.const -1
            i32.xor
            i32.or
            i32.xor
            i32.store
            i32.const 320
            local.get 4
            local.get 5
            local.get 2
            i32.const -1
            i32.xor
            i32.or
            i32.xor
            i32.store
            i32.const 320
            i32.const 320
            i32.load
            local.tee 2
            i32.const 1
            i32.shl
            local.get 2
            i32.const 31
            i32.shr_s
            i32.xor
            i32.store
            i32.const 328
            i32.const 328
            i32.load
            local.tee 2
            i32.const 10
            i32.shr_s
            local.get 2
            i32.const 22
            i32.shl
            i32.xor
            i32.store
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        i32.const 320
        i32.const 320
        i32.load
        local.get 3
        i32.const 68
        i32.add
        local.tee 1
        i32.load
        i32.const 16
        i32.shl
        local.get 2
        i32.xor
        i32.xor
        i32.store
        i32.const 324
        i32.const 324
        i32.load
        local.get 3
        i32.load offset=4
        i32.xor
        i32.store
        i32.const 328
        i32.const 328
        i32.load
        local.get 1
        i32.load
        local.get 3
        i32.load offset=8
        i32.xor
        i32.xor
        i32.store
        i32.const 320
        call 0
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        br 1 (;@1;)
      else
        local.get 10
        i32.const 128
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
  (global (;0;) (mut i32) (i32.const 368))
  (global (;1;) i32 (i32.const 256))
  (global (;2;) i32 (i32.const 320))
  (global (;3;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 2))
  (export "in_key" (global 1))
  (export "in" (global 2))
  (data (;0;) (i32.const 256) "\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff"))
