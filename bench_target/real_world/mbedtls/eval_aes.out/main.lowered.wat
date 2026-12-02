(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32 i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;3;) (func (result i32)))
  (type (;4;) (func (param i32 i32) (result i32)))
  (type (;5;) (func (param i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 11
    global.set 0
    global.get 0
    i32.const 2048
    i32.sub
    local.tee 5
    global.set 0
    local.get 11
    i32.const 8
    i32.add
    local.tee 6
    i32.const 10
    i32.store
    i32.const 144
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.const 1024
        i32.add
        local.tee 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.store
        local.get 5
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.store
        local.get 3
        local.get 2
        i32.const 1
        i32.or
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.const 1
        i32.shl
        i32.const 254
        i32.and
        local.get 1
        i32.xor
        local.tee 3
        local.get 1
        i32.const 24
        i32.shl
        i32.const 31
        i32.shr_s
        i32.const 27
        i32.and
        i32.xor
        local.tee 1
        i32.store
        local.get 5
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.store
        local.get 3
        i32.const 24
        i32.shl
        i32.const 31
        i32.shr_s
        i32.const 27
        i32.and
        local.get 1
        i32.const 1
        i32.shl
        i32.const 254
        i32.and
        local.get 1
        i32.xor
        i32.xor
        local.set 1
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        i32.const 256
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 192
      i32.const 27
      i32.store
      i32.const 196
      i32.const 54
      i32.store
      i32.const 184
      i32.const 64
      i32.store
      i32.const 188
      i32.const 128
      i32.store
      i32.const 176
      i32.const 16
      i32.store
      i32.const 180
      i32.const 32
      i32.store
      i32.const 168
      i32.const 4
      i32.store
      i32.const 172
      i32.const 8
      i32.store
      i32.const 160
      i32.const 1
      i32.store
      i32.const 164
      i32.const 2
      i32.store
      i32.const 208
      i32.const 99
      i32.store8
      i32.const 8755
      i32.const 0
      i32.store8
      i32.const 1
      local.set 1
      loop  ;; label = @2
        local.get 1
        i32.const 208
        i32.add
        i32.const 0
        local.get 5
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.sub
        i32.const 2
        i32.shl
        local.get 5
        i32.add
        i32.const 2044
        i32.add
        i32.load
        local.tee 2
        local.get 2
        i32.const 1
        i32.shl
        local.get 2
        i32.const 7
        i32.shr_u
        i32.or
        i32.const 255
        i32.and
        local.tee 2
        i32.xor
        local.get 2
        i32.const 1
        i32.shl
        i32.const 254
        i32.and
        local.tee 3
        local.get 2
        i32.const 7
        i32.shr_u
        i32.or
        local.tee 2
        i32.xor
        local.get 2
        i32.const 1
        i32.shl
        i32.const 254
        i32.and
        local.tee 2
        local.get 3
        i32.const 7
        i32.shr_u
        i32.or
        local.tee 3
        i32.xor
        local.get 3
        i32.const 1
        i32.shl
        i32.const 254
        i32.and
        local.get 2
        i32.const 7
        i32.shr_u
        i32.or
        i32.xor
        i32.const 99
        i32.xor
        local.tee 2
        i32.store8
        local.get 2
        i32.const 8656
        i32.add
        local.get 1
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        i32.const 256
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 2
      i32.const 99
      local.set 3
      local.get 5
      i32.load offset=44
      local.set 8
      local.get 5
      i32.load offset=52
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 10
      local.get 5
      i32.load offset=56
      local.set 12
      loop  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        local.tee 1
        i32.const 4560
        i32.add
        local.get 3
        i32.const 24
        i32.shl
        i32.const 31
        i32.shr_s
        i32.const 27
        i32.and
        local.get 3
        i32.const 1
        i32.shl
        i32.xor
        local.tee 7
        i32.const 255
        i32.and
        local.get 3
        i32.const 255
        i32.and
        local.tee 4
        i32.const 8
        i32.shl
        i32.or
        local.get 4
        i32.const 16
        i32.shl
        i32.or
        local.tee 13
        local.get 3
        local.get 7
        i32.xor
        i32.const 255
        i32.and
        local.tee 3
        i32.const 24
        i32.shl
        i32.or
        i32.store
        local.get 1
        i32.const 5584
        i32.add
        local.get 13
        i32.const 8
        i32.shl
        local.get 3
        i32.or
        local.tee 3
        i32.store
        local.get 1
        i32.const 6608
        i32.add
        local.get 3
        i32.const 8
        i32.shl
        local.get 4
        i32.or
        local.tee 3
        i32.store
        local.get 1
        i32.const 7632
        i32.add
        local.get 3
        i32.const 8
        i32.shl
        local.get 4
        i32.or
        i32.store
        i32.const 0
        local.set 3
        i32.const 0
        local.set 4
        local.get 2
        i32.const 8656
        i32.add
        i32.load8_u
        local.tee 7
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1024
          i32.add
          local.tee 4
          local.get 5
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 7
          local.get 10
          i32.add
          i32.const 255
          i32.rem_s
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 8
          i32.shl
          local.get 7
          local.get 12
          i32.add
          i32.const 255
          i32.rem_s
          i32.const 2
          i32.shl
          local.get 4
          i32.add
          i32.load
          i32.xor
          local.get 7
          local.get 9
          i32.add
          i32.const 255
          i32.rem_s
          i32.const 2
          i32.shl
          local.get 4
          i32.add
          i32.load
          i32.const 16
          i32.shl
          i32.xor
          local.set 3
          local.get 7
          local.get 8
          i32.add
          i32.const 255
          i32.rem_s
          i32.const 2
          i32.shl
          local.get 4
          i32.add
          i32.load
        else
          local.get 4
        end
        local.set 4
        local.get 1
        i32.const 464
        i32.add
        local.get 4
        i32.const 24
        i32.shl
        local.get 3
        i32.xor
        local.tee 4
        i32.store
        local.get 1
        i32.const 1488
        i32.add
        local.get 3
        i32.const 8
        i32.shl
        local.get 4
        i32.const 24
        i32.shr_u
        i32.or
        local.tee 3
        i32.store
        local.get 1
        i32.const 2512
        i32.add
        local.get 3
        i32.const 8
        call 14
        i32.store
        local.get 1
        i32.const 3536
        i32.add
        local.get 3
        i32.const 16
        call 14
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        i32.const 256
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 208
          i32.add
          i32.load8_u
          local.set 3
          br 1 (;@2;)
        end
      end
      i32.const 144
      i32.const 1
      i32.store8
    end
    local.get 6
    local.get 6
    i32.const 8
    i32.add
    local.tee 1
    i32.store offset=4
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 6
      local.get 2
      i32.const 2
      i32.shl
      local.tee 3
      i32.add
      i32.const 8
      i32.add
      local.get 3
      i32.const 96
      i32.add
      local.tee 4
      i32.load8_u
      local.get 4
      i32.load8_u offset=1
      i32.const 8
      i32.shl
      i32.or
      local.get 4
      i32.load8_u offset=2
      i32.const 16
      i32.shl
      local.get 4
      i32.load8_u offset=3
      i32.const 24
      i32.shl
      i32.or
      i32.or
      i32.store
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 1
    i32.load
    local.set 3
    i32.const 0
    local.set 4
    loop  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.const 8
      i32.shr_u
      i32.const 255
      i32.and
      i32.const 208
      i32.add
      i32.load8_u
      local.get 4
      i32.const 2
      i32.shl
      i32.const 160
      i32.add
      i32.load
      local.get 3
      i32.xor
      i32.xor
      local.get 2
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      i32.const 208
      i32.add
      i32.load8_u
      i32.const 8
      i32.shl
      i32.xor
      local.get 2
      i32.const 24
      i32.shr_u
      i32.const 208
      i32.add
      i32.load8_u
      i32.const 16
      i32.shl
      i32.xor
      local.get 2
      i32.const 255
      i32.and
      i32.const 208
      i32.add
      i32.load8_u
      i32.const 24
      i32.shl
      i32.xor
      local.tee 3
      i32.store offset=16
      local.get 1
      local.get 3
      local.get 1
      i32.load offset=4
      i32.xor
      local.tee 6
      i32.store offset=20
      local.get 1
      local.get 1
      i32.load offset=8
      local.get 6
      i32.xor
      local.tee 6
      i32.store offset=24
      local.get 1
      local.get 2
      local.get 6
      i32.xor
      i32.store offset=28
      local.get 1
      i32.const 16
      i32.add
      local.set 1
      local.get 4
      i32.const 1
      i32.add
      local.tee 4
      i32.const 10
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 5
    i32.const 2048
    i32.add
    global.set 0
    local.get 0
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 1
        global.set 0
        local.get 11
        i32.const 8
        i32.add
        local.tee 7
        i32.load offset=4
        local.set 2
        local.get 1
        i32.const 80
        i32.load8_u
        i32.const 81
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 82
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 83
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.tee 3
        i32.store
        local.get 1
        local.get 3
        local.get 2
        i32.load
        i32.xor
        local.tee 3
        i32.store
        local.get 1
        i32.const 84
        i32.load8_u
        i32.const 85
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 86
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 87
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.tee 5
        i32.store offset=4
        local.get 1
        local.get 5
        local.get 2
        i32.load offset=4
        i32.xor
        local.tee 5
        i32.store offset=4
        local.get 1
        i32.const 88
        i32.load8_u
        i32.const 89
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 90
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 91
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.tee 4
        i32.store offset=8
        local.get 1
        local.get 4
        local.get 2
        i32.load offset=8
        i32.xor
        local.tee 4
        i32.store offset=8
        local.get 1
        i32.const 92
        i32.load8_u
        i32.const 93
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 94
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 95
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.tee 6
        i32.store offset=12
        local.get 1
        local.get 6
        local.get 2
        i32.load offset=12
        i32.xor
        local.tee 6
        i32.store offset=12
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 7
        i32.load
        local.tee 7
        i32.const 4
        i32.ge_s
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.shr_u
          local.set 10
          loop  ;; label = @4
            local.get 1
            local.get 6
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 4
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 5
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 3
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 7
            i32.store offset=16
            local.get 1
            local.get 3
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 6
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 4
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 5
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=4
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 8
            i32.store offset=20
            local.get 1
            local.get 5
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 3
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 6
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 4
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=8
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 9
            i32.store offset=24
            local.get 1
            local.get 4
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 5
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 3
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 6
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=12
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 6
            i32.store offset=28
            local.get 1
            local.get 6
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 9
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 8
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 7
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=16
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 3
            i32.store
            local.get 1
            local.get 7
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 6
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 9
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 8
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=20
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 5
            i32.store offset=4
            local.get 1
            local.get 8
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 7
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 6
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 9
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=24
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 4
            i32.store offset=8
            local.get 1
            local.get 9
            i32.const 22
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 7632
            i32.add
            i32.load
            local.get 8
            i32.const 14
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 6608
            i32.add
            i32.load
            local.get 7
            i32.const 6
            i32.shr_u
            i32.const 1020
            i32.and
            i32.const 5584
            i32.add
            i32.load
            local.get 6
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.const 4560
            i32.add
            i32.load
            local.get 2
            i32.load offset=28
            i32.xor
            i32.xor
            i32.xor
            i32.xor
            local.tee 6
            i32.store offset=12
            local.get 2
            i32.const 32
            i32.add
            local.set 2
            local.get 10
            i32.const 2
            i32.gt_s
            local.set 7
            local.get 10
            i32.const 1
            i32.sub
            local.set 10
            local.get 7
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 6
        i32.const 22
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 7632
        i32.add
        i32.load
        local.get 4
        i32.const 14
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 6608
        i32.add
        i32.load
        local.get 5
        i32.const 6
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 5584
        i32.add
        i32.load
        local.get 3
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 4560
        i32.add
        i32.load
        local.get 2
        i32.load
        i32.xor
        i32.xor
        i32.xor
        i32.xor
        local.tee 7
        i32.store offset=16
        local.get 1
        local.get 3
        i32.const 22
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 7632
        i32.add
        i32.load
        local.get 6
        i32.const 14
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 6608
        i32.add
        i32.load
        local.get 4
        i32.const 6
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 5584
        i32.add
        i32.load
        local.get 5
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 4560
        i32.add
        i32.load
        local.get 2
        i32.load offset=4
        i32.xor
        i32.xor
        i32.xor
        i32.xor
        local.tee 8
        i32.store offset=20
        local.get 1
        local.get 5
        i32.const 22
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 7632
        i32.add
        i32.load
        local.get 3
        i32.const 14
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 6608
        i32.add
        i32.load
        local.get 6
        i32.const 6
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 5584
        i32.add
        i32.load
        local.get 4
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 4560
        i32.add
        i32.load
        local.get 2
        i32.load offset=8
        i32.xor
        i32.xor
        i32.xor
        i32.xor
        local.tee 9
        i32.store offset=24
        local.get 1
        local.get 4
        i32.const 22
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 7632
        i32.add
        i32.load
        local.get 5
        i32.const 14
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 6608
        i32.add
        i32.load
        local.get 3
        i32.const 6
        i32.shr_u
        i32.const 1020
        i32.and
        i32.const 5584
        i32.add
        i32.load
        local.get 6
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 4560
        i32.add
        i32.load
        local.get 2
        i32.load offset=12
        i32.xor
        i32.xor
        i32.xor
        i32.xor
        local.tee 3
        i32.store offset=28
        local.get 1
        local.get 2
        i32.load offset=16
        local.get 7
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.xor
        local.tee 5
        local.get 8
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 8
        i32.shl
        i32.xor
        local.tee 4
        local.get 9
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.xor
        local.tee 6
        local.get 3
        i32.const 24
        i32.shr_u
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 24
        i32.shl
        i32.xor
        local.tee 10
        i32.store
        local.get 1
        local.get 2
        i32.load offset=20
        local.get 8
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.xor
        local.tee 12
        local.get 9
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 8
        i32.shl
        i32.xor
        local.tee 13
        local.get 3
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.xor
        local.tee 14
        local.get 7
        i32.const 24
        i32.shr_u
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 24
        i32.shl
        i32.xor
        local.tee 15
        i32.store offset=4
        local.get 1
        local.get 2
        i32.load offset=24
        local.get 9
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.xor
        local.tee 16
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 8
        i32.shl
        i32.xor
        local.tee 17
        local.get 7
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.xor
        local.tee 18
        local.get 8
        i32.const 24
        i32.shr_u
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 24
        i32.shl
        i32.xor
        local.tee 19
        i32.store offset=8
        local.get 1
        local.get 2
        i32.load offset=28
        local.get 3
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.xor
        local.tee 2
        local.get 7
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 8
        i32.shl
        i32.xor
        local.tee 3
        local.get 8
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.xor
        local.tee 7
        local.get 9
        i32.const 24
        i32.shr_u
        i32.const 208
        i32.add
        i32.load8_u
        i32.const 24
        i32.shl
        i32.xor
        local.tee 8
        i32.store offset=12
        i32.const 126
        local.get 7
        i32.const 16
        i32.shr_u
        i32.store8
        i32.const 125
        local.get 3
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 124
        local.get 2
        i32.store8
        i32.const 123
        local.get 19
        i32.const 24
        i32.shr_u
        i32.store8
        i32.const 122
        local.get 18
        i32.const 16
        i32.shr_u
        i32.store8
        i32.const 121
        local.get 17
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 120
        local.get 16
        i32.store8
        i32.const 119
        local.get 15
        i32.const 24
        i32.shr_u
        i32.store8
        i32.const 118
        local.get 14
        i32.const 16
        i32.shr_u
        i32.store8
        i32.const 117
        local.get 13
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 116
        local.get 12
        i32.store8
        i32.const 115
        local.get 10
        i32.const 24
        i32.shr_u
        i32.store8
        i32.const 114
        local.get 6
        i32.const 16
        i32.shr_u
        i32.store8
        i32.const 113
        local.get 4
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 112
        local.get 5
        i32.store8
        i32.const 127
        local.get 8
        i32.const 24
        i32.shr_u
        i32.store8
        local.get 1
        i32.const 0
        i32.const 32
        i32.const 64
        i32.load
        call_indirect (type 1)
        drop
        local.get 1
        i32.const 32
        i32.add
        global.set 0
        local.get 20
        i32.const 1
        i32.add
        local.tee 20
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 11
    i32.const 288
    i32.add
    global.set 0
    i32.const 0
    return)
  (func (;1;) (type 3) (result i32)
    i32.const 8912
    return)
  (func (;2;) (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8
      local.get 0
      local.get 2
      i32.add
      local.tee 3
      i32.const 1
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8 offset=2
      local.get 0
      local.get 1
      i32.store8 offset=1
      local.get 3
      i32.const 3
      i32.sub
      local.get 1
      i32.store8
      local.get 3
      i32.const 2
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8 offset=3
      local.get 3
      i32.const 4
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 0
      i32.sub
      i32.const 3
      i32.and
      local.tee 4
      i32.add
      local.tee 3
      local.get 1
      i32.const 255
      i32.and
      i32.const 16843009
      i32.mul
      local.tee 1
      i32.store
      local.get 3
      local.get 2
      local.get 4
      i32.sub
      i32.const -4
      i32.and
      local.tee 4
      i32.add
      local.tee 2
      i32.const 4
      i32.sub
      local.get 1
      i32.store
      local.get 4
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 8
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 12
      i32.sub
      local.get 1
      i32.store
      local.get 4
      i32.const 25
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.store offset=24
      local.get 3
      local.get 1
      i32.store offset=20
      local.get 3
      local.get 1
      i32.store offset=16
      local.get 3
      local.get 1
      i32.store offset=12
      local.get 2
      i32.const 16
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 20
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 24
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 28
      i32.sub
      local.get 1
      i32.store
      local.get 4
      local.get 3
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee 4
      i32.sub
      local.tee 2
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.const 1
      i32.const 1
      call 13
      local.set 5
      global.get 7
      local.set 6
      local.get 3
      local.get 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.store offset=24
        local.get 1
        local.get 6
        i32.store offset=28
        local.get 1
        local.get 5
        i32.store offset=16
        local.get 1
        local.get 6
        i32.store offset=20
        local.get 1
        local.get 5
        i32.store offset=8
        local.get 1
        local.get 6
        i32.store offset=12
        local.get 1
        local.get 5
        i32.store
        local.get 1
        local.get 6
        i32.store offset=4
        local.get 1
        i32.const 32
        i32.add
        local.set 1
        local.get 2
        i32.const 32
        i32.sub
        local.tee 2
        i32.const 31
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    return)
  (func (;3;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 128
      i32.load
      local.tee 1
      local.get 0
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 2
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 2
        i32.const 0
        local.get 1
        local.get 3
        i32.ge_u
        select
        br_if 0 (;@2;)
        local.get 3
        memory.size
        i32.const 16
        i32.shl
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 128
        local.get 3
        i32.store
        local.get 1
        br 1 (;@1;)
      end
      i32.const 8912
      i32.const 48
      i32.store
      i32.const -1
    end
    local.tee 3
    i32.const -1
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      local.get 3
      i32.add
      local.tee 2
      i32.const 16
      i32.sub
      local.tee 1
      i32.const 16
      i32.store offset=12
      local.get 1
      i32.const 16
      i32.store
      block  ;; label = @2
        block (result i32)  ;; label = @3
          i32.const 9952
          i32.load
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=8
          else
            i32.const 0
          end
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            i32.const -2
            i32.and
            i32.sub
            local.tee 4
            i32.const 4
            i32.sub
            i32.load
            local.set 5
            local.get 0
            local.get 2
            i32.store offset=8
            i32.const -16
            local.get 4
            local.get 5
            i32.const -2
            i32.and
            i32.sub
            local.tee 0
            i32.load
            local.get 0
            i32.add
            i32.const 4
            i32.sub
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            drop
            local.get 0
            i32.load offset=4
            local.tee 2
            local.get 0
            i32.load offset=8
            i32.store offset=8
            local.get 0
            i32.load offset=8
            local.get 2
            i32.store offset=4
            local.get 0
            local.get 1
            local.get 0
            i32.sub
            local.tee 1
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          i32.const 16
          i32.store offset=12
          local.get 3
          i32.const 16
          i32.store
          local.get 3
          local.get 2
          i32.store offset=8
          local.get 3
          local.get 0
          i32.store offset=4
          i32.const 9952
          local.get 3
          i32.store
          i32.const 16
        end
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        local.get 0
        i32.sub
        local.tee 1
        i32.store
      end
      local.get 1
      i32.const -4
      i32.and
      local.get 0
      i32.add
      i32.const 4
      i32.sub
      local.get 1
      i32.const 1
      i32.or
      i32.store
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i32.load
        i32.const 8
        i32.sub
        local.tee 1
        i32.const 127
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 3
          i32.shr_u
          i32.const 1
          i32.sub
          br 1 (;@2;)
        end
        local.get 1
        i32.const 29
        local.get 1
        i32.clz
        local.tee 2
        i32.sub
        i32.shr_u
        i32.const 4
        i32.xor
        local.get 2
        i32.const 2
        i32.shl
        i32.sub
        i32.const 110
        i32.add
        local.tee 4
        local.get 1
        i32.const 4095
        i32.le_u
        br_if 0 (;@2;)
        drop
        i32.const 63
        local.get 1
        i32.const 30
        local.get 2
        i32.sub
        i32.shr_u
        i32.const 2
        i32.xor
        local.get 2
        i32.const 1
        i32.shl
        i32.sub
        i32.const 71
        i32.add
        local.tee 1
        local.get 1
        i32.const 63
        i32.ge_u
        select
      end
      local.tee 1
      i32.const 4
      i32.shl
      local.tee 2
      i32.const 8928
      i32.add
      i32.store offset=4
      local.get 0
      local.get 2
      i32.const 8936
      i32.add
      local.tee 2
      i32.load
      i32.store offset=8
      local.get 2
      local.get 0
      i32.store
      local.get 0
      i32.load offset=8
      local.get 0
      i32.store offset=4
      i32.const 9960
      i32.load
      local.set 2
      i32.const 9964
      i32.load
      local.set 4
      local.get 1
      i32.const 31
      i32.and
      local.set 5
      local.get 1
      i32.const 63
      i32.and
      i32.const 32
      i32.ge_u
      if (result i32)  ;; label = @2
        i32.const 1
        local.get 5
        i32.shl
        local.set 0
        i32.const 0
      else
        i32.const 1
        local.get 5
        i32.shl
        i32.const 1
        i32.sub
        i32.const 1
        i32.const 32
        local.get 5
        i32.sub
        i32.shr_u
        i32.and
        local.set 0
        i32.const 1
        local.get 5
        i32.shl
      end
      local.set 1
      i32.const 9960
      local.get 2
      local.get 1
      i32.or
      i32.store
      i32.const 9964
      local.get 0
      local.get 4
      i32.or
      i32.store
      i32.const 0
    else
      local.get 4
    end
    drop
    local.get 3
    i32.const -1
    i32.ne
    return)
  (func (;4;) (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    local.tee 3
    i32.add
    i32.const 1
    i32.sub
    i32.const 0
    local.get 1
    i32.sub
    i32.and
    local.tee 4
    local.get 2
    i32.add
    local.get 0
    i32.load
    local.tee 1
    local.get 0
    i32.add
    i32.const 4
    i32.sub
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 0
      i32.load offset=8
      i32.store offset=8
      local.get 0
      i32.load offset=8
      local.get 5
      i32.store offset=4
      local.get 3
      local.get 4
      i32.ne
      if  ;; label = @2
        local.get 4
        local.get 3
        i32.sub
        local.tee 3
        local.get 0
        local.get 0
        i32.const 4
        i32.sub
        i32.load
        i32.const -2
        i32.and
        i32.sub
        local.tee 5
        i32.load
        i32.add
        local.set 4
        local.get 5
        local.get 4
        i32.store
        local.get 4
        i32.const -4
        i32.and
        local.get 5
        i32.add
        i32.const 4
        i32.sub
        local.get 4
        i32.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        local.get 3
        i32.sub
        local.tee 1
        i32.store
      end
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 24
        i32.add
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          i32.const 8
          i32.add
          local.tee 5
          local.get 1
          local.get 2
          i32.sub
          i32.const 8
          i32.sub
          local.tee 1
          i32.store
          local.get 1
          i32.const -4
          i32.and
          local.get 5
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.const 1
          i32.or
          i32.store
          local.get 5
          block (result i32)  ;; label = @4
            local.get 5
            i32.load
            i32.const 8
            i32.sub
            local.tee 1
            i32.const 127
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 3
              i32.shr_u
              i32.const 1
              i32.sub
              br 1 (;@4;)
            end
            local.get 1
            i32.const 29
            local.get 1
            i32.clz
            local.tee 3
            i32.sub
            i32.shr_u
            i32.const 4
            i32.xor
            local.get 3
            i32.const 2
            i32.shl
            i32.sub
            i32.const 110
            i32.add
            local.tee 4
            local.get 1
            i32.const 4095
            i32.le_u
            br_if 0 (;@4;)
            drop
            i32.const 63
            local.get 1
            i32.const 30
            local.get 3
            i32.sub
            i32.shr_u
            i32.const 2
            i32.xor
            local.get 3
            i32.const 1
            i32.shl
            i32.sub
            i32.const 71
            i32.add
            local.tee 1
            local.get 1
            i32.const 63
            i32.ge_u
            select
          end
          local.tee 1
          i32.const 4
          i32.shl
          local.tee 3
          i32.const 8928
          i32.add
          i32.store offset=4
          local.get 5
          local.get 3
          i32.const 8936
          i32.add
          local.tee 3
          i32.load
          i32.store offset=8
          local.get 3
          local.get 5
          i32.store
          local.get 5
          i32.load offset=8
          local.get 5
          i32.store offset=4
          i32.const 9960
          i32.load
          local.set 3
          i32.const 9964
          i32.load
          local.set 5
          local.get 1
          i32.const 31
          i32.and
          local.set 4
          local.get 1
          i32.const 63
          i32.and
          i32.const 32
          i32.ge_u
          if (result i32)  ;; label = @4
            i32.const 1
            local.get 4
            i32.shl
            local.set 1
            i32.const 0
          else
            i32.const 1
            local.get 4
            i32.shl
            i32.const 1
            i32.sub
            i32.const 1
            i32.const 32
            local.get 4
            i32.sub
            i32.shr_u
            i32.and
            local.set 1
            i32.const 1
            local.get 4
            i32.shl
          end
          local.set 4
          i32.const 9960
          local.get 3
          local.get 4
          i32.or
          i32.store
          i32.const 9964
          local.get 1
          local.get 5
          i32.or
          i32.store
          local.get 0
          local.get 2
          i32.const 8
          i32.add
          local.tee 1
          i32.store
          local.get 1
          i32.const -4
          i32.and
          local.get 0
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
      end
      local.get 0
      i32.const 4
      i32.add
    else
      i32.const 0
    end
    return)
  (func (;5;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 8
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const -57
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            i32.const 8
            local.get 9
            local.get 9
            i32.const 8
            i32.le_u
            select
            local.set 9
            i32.const 9964
            i32.load
            local.tee 2
            local.set 6
            i32.const 9960
            i32.load
            local.tee 7
            local.set 11
            block (result i32)  ;; label = @5
              i32.const 8
              local.get 0
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              local.get 0
              i32.const 8
              i32.le_u
              select
              local.tee 0
              i32.const 127
              i32.le_u
              if  ;; label = @6
                local.get 0
                i32.const 3
                i32.shr_u
                i32.const 1
                i32.sub
                br 1 (;@5;)
              end
              local.get 0
              i32.const 29
              local.get 0
              i32.clz
              local.tee 1
              i32.sub
              i32.shr_u
              i32.const 4
              i32.xor
              local.get 1
              i32.const 2
              i32.shl
              i32.sub
              i32.const 110
              i32.add
              local.tee 3
              local.get 0
              i32.const 4095
              i32.le_u
              br_if 0 (;@5;)
              drop
              i32.const 63
              local.get 0
              i32.const 30
              local.get 1
              i32.sub
              i32.shr_u
              i32.const 2
              i32.xor
              local.get 1
              i32.const 1
              i32.shl
              i32.sub
              i32.const 71
              i32.add
              local.tee 1
              local.get 1
              i32.const 63
              i32.ge_u
              select
            end
            local.tee 8
            local.tee 4
            i32.const 31
            i32.and
            local.set 5
            local.get 4
            i32.const 63
            i32.and
            i32.const 32
            i32.ge_u
            if (result i32)  ;; label = @5
              i32.const 0
              local.set 3
              local.get 2
              local.get 5
              i32.shr_u
            else
              local.get 2
              local.get 5
              i32.shr_u
              local.set 3
              i32.const 1
              local.get 5
              i32.shl
              i32.const 1
              i32.sub
              local.get 2
              i32.and
              i32.const 32
              local.get 5
              i32.sub
              i32.shl
              local.get 11
              local.get 5
              i32.shr_u
              i32.or
            end
            local.tee 10
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 3
                local.tee 1
                i32.or
                if (result i32)  ;; label = @7
                  loop  ;; label = @8
                    local.get 10
                    local.set 6
                    local.get 1
                    local.tee 2
                    local.set 3
                    local.get 10
                    local.get 2
                    call 12
                    local.tee 10
                    local.set 7
                    global.get 7
                    local.tee 1
                    local.set 2
                    local.get 6
                    local.set 4
                    local.get 7
                    local.tee 11
                    i32.const 31
                    i32.and
                    local.set 5
                    local.get 11
                    i32.const 63
                    i32.and
                    i32.const 32
                    i32.ge_u
                    if (result i32)  ;; label = @9
                      i32.const 0
                      local.set 2
                      local.get 3
                      local.get 5
                      i32.shr_u
                    else
                      local.get 3
                      local.get 5
                      i32.shr_u
                      local.set 2
                      i32.const 1
                      local.get 5
                      i32.shl
                      i32.const 1
                      i32.sub
                      local.get 3
                      i32.and
                      i32.const 32
                      local.get 5
                      i32.sub
                      i32.shl
                      local.get 4
                      local.get 5
                      i32.shr_u
                      i32.or
                    end
                    local.set 7
                    local.get 2
                    local.set 6
                    block (result i32)  ;; label = @9
                      local.get 10
                      local.get 8
                      i32.add
                      local.tee 8
                      i32.const 4
                      i32.shl
                      local.tee 2
                      i32.const 8936
                      i32.add
                      i32.load
                      local.tee 1
                      local.get 2
                      i32.const 8928
                      i32.add
                      local.tee 4
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        local.get 9
                        local.get 0
                        call 4
                        local.tee 3
                        br_if 7 (;@3;)
                        local.get 1
                        i32.load offset=4
                        local.tee 3
                        local.get 1
                        i32.load offset=8
                        i32.store offset=8
                        local.get 1
                        i32.load offset=8
                        local.get 3
                        i32.store offset=4
                        local.get 1
                        local.get 4
                        i32.store offset=8
                        local.get 1
                        local.get 2
                        i32.const 8932
                        i32.add
                        local.tee 2
                        i32.load
                        i32.store offset=4
                        local.get 2
                        local.get 1
                        i32.store
                        local.get 1
                        i32.load offset=4
                        local.get 1
                        i32.store offset=8
                        local.get 8
                        i32.const 1
                        i32.add
                        local.set 8
                        local.get 6
                        local.set 2
                        local.get 7
                        local.set 3
                        local.get 2
                        i32.const 1
                        i32.shr_u
                        local.set 4
                        local.get 2
                        i32.const 1
                        i32.and
                        i32.const 31
                        i32.shl
                        local.get 3
                        i32.const 1
                        i32.shr_u
                        i32.or
                        local.set 1
                        local.get 4
                        br 1 (;@9;)
                      end
                      i32.const 9960
                      i32.load
                      local.set 2
                      i32.const 9964
                      i32.load
                      local.set 3
                      i32.const -2
                      i32.const -1
                      local.get 8
                      i32.const 0
                      call 15
                      local.set 1
                      global.get 7
                      local.set 4
                      i32.const 9960
                      local.get 2
                      local.get 1
                      i32.and
                      i32.store
                      i32.const 9964
                      local.get 3
                      local.get 4
                      i32.and
                      i32.store
                      local.get 7
                      i32.const 1
                      i32.xor
                      local.set 1
                      local.get 6
                    end
                    local.set 2
                    local.get 1
                    local.set 10
                    local.get 10
                    local.get 2
                    local.tee 1
                    i32.or
                    br_if 0 (;@8;)
                  end
                  i32.const 9964
                  i32.load
                  local.set 6
                  i32.const 9960
                  i32.load
                else
                  local.get 7
                end
                local.tee 7
                local.set 2
                local.get 2
                local.get 6
                i32.or
                if  ;; label = @7
                  i32.const 63
                  local.get 6
                  i32.clz
                  local.tee 4
                  i32.const 32
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.clz
                    i32.const 32
                    i32.add
                  else
                    local.get 4
                  end
                  i32.sub
                  local.tee 4
                  i32.const 4
                  i32.shl
                  local.tee 2
                  i32.const 8936
                  i32.add
                  i32.load
                  local.set 1
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    local.get 7
                    i32.const 1073741824
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    i32.const 99
                    local.set 8
                    local.get 1
                    local.get 2
                    i32.const 8928
                    i32.add
                    local.tee 2
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 8
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 9
                      local.get 0
                      call 4
                      local.tee 3
                      br_if 6 (;@3;)
                      local.get 8
                      i32.const 1
                      i32.sub
                      local.set 8
                      local.get 1
                      i32.load offset=8
                      local.tee 1
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.set 1
                  end
                  local.get 0
                  i32.const 48
                  i32.add
                  call 3
                  br_if 2 (;@5;)
                  local.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 1
                  local.get 4
                  i32.const 4
                  i32.shl
                  i32.const 8928
                  i32.add
                  local.tee 2
                  i32.eq
                  br_if 5 (;@2;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 9
                    local.get 0
                    call 4
                    local.tee 3
                    br_if 5 (;@3;)
                    local.get 1
                    i32.load offset=8
                    local.tee 1
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 5 (;@2;)
                end
              end
              local.get 0
              i32.const 48
              i32.add
              call 3
              i32.eqz
              br_if 3 (;@2;)
            end
            i32.const 0
            local.set 3
            local.get 9
            local.get 9
            i32.const 1
            i32.sub
            i32.and
            br_if 1 (;@3;)
            local.get 0
            i32.const -57
            i32.le_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        br 1 (;@1;)
      end
      i32.const 0
    end
    return)
  (func (;6;) (type 3) (result i32)
    global.get 0
    return)
  (func (;7;) (type 5) (param i32)
    local.get 0
    global.set 0)
  (func (;8;) (type 0) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0
    return)
  (func (;9;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.shl
    i32.const 16711680
    i32.and
    local.get 0
    i32.const 24
    i32.shl
    i32.or
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 0
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    return)
  (func (;10;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.shl
    local.get 0
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    return)
  (func (;11;) (type 2) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    local.tee 4
    i32.const 16
    i32.shr_u
    local.tee 8
    local.get 0
    local.tee 5
    i32.const 16
    i32.shr_u
    local.tee 9
    i32.mul
    local.set 7
    local.get 5
    local.set 6
    i32.const 0
    local.set 0
    local.get 1
    local.set 1
    local.get 1
    local.get 4
    i32.mul
    local.get 7
    i32.add
    local.set 7
    local.get 3
    local.set 0
    local.get 2
    local.set 1
    i32.const 0
    local.set 6
    local.get 0
    local.set 0
    local.get 0
    local.get 5
    i32.mul
    local.get 7
    i32.add
    local.get 4
    i32.const 65535
    i32.and
    local.tee 4
    local.get 5
    i32.const 65535
    i32.and
    local.tee 5
    i32.mul
    local.tee 2
    i32.const 16
    i32.shr_u
    local.get 4
    local.get 9
    i32.mul
    i32.add
    local.tee 4
    i32.const 16
    i32.shr_u
    i32.add
    local.get 5
    local.get 8
    i32.mul
    local.get 4
    i32.const 65535
    i32.and
    i32.add
    local.tee 4
    i32.const 16
    i32.shr_u
    i32.add
    local.set 0
    local.get 0
    local.set 1
    i32.const 0
    local.set 0
    local.get 1
    global.set 7
    local.get 0
    local.get 2
    i32.const 65535
    i32.and
    local.get 4
    i32.const 16
    i32.shl
    i32.or
    i32.or
    return)
  (func (;12;) (type 4) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.or
    if  ;; label = @1
      i32.const 63
      local.get 0
      i32.const 1
      i32.sub
      local.get 0
      i32.xor
      local.set 2
      local.get 1
      local.get 1
      local.get 0
      i32.eqz
      i32.sub
      i32.xor
      i32.clz
      local.tee 0
      i32.const 32
      i32.eq
      if (result i32)  ;; label = @2
        local.get 2
        i32.clz
        i32.const 32
        i32.add
      else
        local.get 0
      end
      local.tee 0
      i32.sub
      local.set 2
      i32.const 0
      local.get 0
      i32.const 63
      i32.gt_u
      i32.sub
      global.set 7
      local.get 2
      return
    end
    i32.const 0
    global.set 7
    i32.const 64
    return)
  (func (;13;) (type 2) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call 11
    local.set 3
    local.get 3
    return)
  (func (;14;) (type 4) (param i32 i32) (result i32)
    (local i32)
    i32.const -1
    local.get 1
    i32.const 31
    i32.and
    local.tee 2
    i32.shr_u
    local.get 0
    i32.and
    local.get 2
    i32.shl
    i32.const -1
    i32.const 0
    local.get 1
    i32.sub
    i32.const 31
    i32.and
    local.tee 1
    i32.shl
    local.get 0
    i32.and
    local.get 1
    i32.shr_u
    i32.or
    return)
  (func (;15;) (type 2) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.set 9
    local.get 2
    i32.const 63
    i32.and
    local.tee 10
    local.set 8
    local.get 8
    local.tee 6
    i32.const 31
    i32.and
    local.set 7
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const -1
      local.get 7
      i32.shr_u
    else
      i32.const -1
      local.get 7
      i32.shr_u
      local.set 4
      i32.const 1
      local.get 7
      i32.shl
      i32.const 1
      i32.sub
      i32.const 32
      local.get 7
      i32.sub
      i32.shl
      i32.const -1
      local.get 7
      i32.shr_u
      i32.or
    end
    local.set 6
    local.get 1
    local.get 4
    i32.and
    local.set 8
    local.get 9
    local.get 6
    i32.and
    local.set 4
    local.get 10
    local.tee 6
    i32.const 31
    i32.and
    local.set 7
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 4
      local.get 7
      i32.shl
      local.set 5
      i32.const 0
    else
      i32.const 1
      local.get 7
      i32.shl
      i32.const 1
      i32.sub
      local.get 4
      i32.const 32
      local.get 7
      i32.sub
      i32.shr_u
      i32.and
      local.get 8
      local.get 7
      i32.shl
      i32.or
      local.set 5
      local.get 4
      local.get 7
      i32.shl
    end
    local.set 9
    local.get 5
    local.set 10
    local.get 0
    local.set 8
    local.get 1
    local.set 0
    i32.const 0
    local.get 2
    local.tee 6
    i32.sub
    local.set 1
    local.get 1
    i32.const 63
    i32.and
    local.tee 2
    local.set 1
    i32.const 0
    local.tee 3
    local.set 5
    local.get 1
    local.tee 6
    i32.const 31
    i32.and
    local.set 4
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const -1
      local.get 4
      i32.shl
      local.set 5
      i32.const 0
    else
      i32.const 1
      local.get 4
      i32.shl
      i32.const 1
      i32.sub
      i32.const -1
      i32.const 32
      local.get 4
      i32.sub
      i32.shr_u
      i32.and
      i32.const -1
      local.get 4
      i32.shl
      i32.or
      local.set 5
      i32.const -1
      local.get 4
      i32.shl
    end
    local.set 1
    local.get 0
    local.get 5
    i32.and
    local.set 0
    local.get 8
    local.get 1
    i32.and
    local.set 5
    local.get 2
    i32.const 31
    i32.and
    local.set 4
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const 0
      local.set 8
      local.get 0
      local.get 4
      i32.shr_u
    else
      local.get 0
      local.get 4
      i32.shr_u
      local.set 8
      i32.const 1
      local.get 4
      i32.shl
      i32.const 1
      i32.sub
      local.get 0
      i32.and
      i32.const 32
      local.get 4
      i32.sub
      i32.shl
      local.get 5
      local.get 4
      i32.shr_u
      i32.or
    end
    local.set 0
    local.get 8
    local.set 5
    local.get 5
    local.get 10
    i32.or
    global.set 7
    local.get 0
    local.get 9
    i32.or
    return)
  (table (;0;) 2 2 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 18160))
  (global (;1;) i32 (i32.const 96))
  (global (;2;) i32 (i32.const 80))
  (global (;3;) i32 (i32.const 112))
  (global (;4;) i32 (i32.const 18160))
  (global (;5;) (mut i32) (i32.const 0))
  (global (;6;) (mut i32) (i32.const 0))
  (global (;7;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "key" (global 1))
  (export "in" (global 2))
  (export "out" (global 3))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 1))
  (export "htonl" (func 9))
  (export "htons" (func 10))
  (export "ntohs" (func 10))
  (export "malloc" (func 5))
  (export "__heap_base" (global 4))
  (export "stackSave" (func 6))
  (export "stackRestore" (func 7))
  (export "stackAlloc" (func 8))
  (elem (;0;) (i32.const 1) func 2)
  (data (;0;) (i32.const 64) "\01")
  (data (;1;) (i32.const 81) "\11\223DUfw\88\99\aa\bb\cc\dd\ee\ff\00\01\02\03\04\05\06\07\08\09\0a\0b\0c\0d\0e\0f\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\aa\f0F"))
