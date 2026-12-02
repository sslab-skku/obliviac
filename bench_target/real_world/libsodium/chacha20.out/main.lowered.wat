(module
  (type (;0;) (func (param i32 i32 i32 i32 i32) (result i32)))
  (type (;1;) (func (param i32 i32)))
  (type (;2;) (func (param i32) (result i32)))
  (type (;3;) (func (param i32)))
  (type (;4;) (func))
  (type (;5;) (func (param i32 i32 i32)))
  (type (;6;) (func (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type (;7;) (func (result i32)))
  (type (;8;) (func (param i32 i32 i32 i32 i32)))
  (type (;9;) (func (param i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type (;10;) (func (param i32 i32) (result i32)))
  (func (;0;) (type 3) (param i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.store offset=12
    local.get 1
    i32.const 64
    i32.store offset=8
    local.get 1
    i32.load offset=12
    local.get 1
    i32.load offset=8
    call 15
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  (func (;1;) (type 4)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 320
    i32.load
    i32.store offset=12
    local.get 0
    i32.load offset=12
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      call_indirect (type 4)
    end
    unreachable)
  (func (;2;) (type 0) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i32.store offset=88
    local.get 5
    local.get 1
    i32.store offset=80
    local.get 5
    local.get 2
    i32.store offset=84
    local.get 5
    local.get 3
    i32.store offset=76
    local.get 5
    local.get 4
    i32.store offset=72
    block  ;; label = @1
      local.get 5
      i32.load offset=80
      local.get 5
      i32.load offset=84
      i32.or
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 5
      i32.const 8
      i32.add
      local.tee 0
      local.get 5
      i32.load offset=72
      call 3
      local.get 0
      local.get 5
      i32.load offset=76
      i32.const 0
      call 4
      local.get 5
      i32.load offset=88
      local.get 5
      i32.load offset=84
      drop
      local.get 5
      i32.load offset=80
      call 15
      local.get 0
      local.get 5
      i32.load offset=88
      local.get 5
      i32.load offset=88
      local.get 5
      i32.load offset=80
      local.get 5
      i32.load offset=84
      call 5
      local.get 0
      call 0
    end
    local.get 5
    i32.const 0
    i32.store offset=92
    local.get 5
    i32.load offset=92
    local.set 0
    local.get 5
    i32.const 96
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;3;) (type 1) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 2
    local.get 1
    i32.store offset=8
    local.get 2
    i32.load offset=12
    i32.const 1634760805
    i32.store
    local.get 2
    i32.load offset=12
    i32.const 4
    i32.add
    i32.const 857760878
    i32.store
    local.get 2
    i32.load offset=12
    i32.const 8
    i32.add
    i32.const 2036477234
    i32.store
    local.get 2
    i32.load offset=12
    i32.const 12
    i32.add
    i32.const 1797285236
    i32.store
    local.get 2
    i32.load offset=8
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 16
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 4
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 20
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 8
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 24
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 12
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 28
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 16
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 32
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 20
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 36
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 24
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 40
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.load offset=8
    i32.const 28
    i32.add
    call 11
    local.set 0
    local.get 2
    i32.load offset=12
    i32.const 44
    i32.add
    local.get 0
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  (func (;4;) (type 5) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    i32.load offset=4
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=4
      call 11
    else
      i32.const 0
    end
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 48
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.load offset=4
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=4
      i32.const 4
      i32.add
      call 11
    else
      i32.const 0
    end
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 52
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.load offset=8
    call 11
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 56
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.load offset=8
    i32.const 4
    i32.add
    call 11
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 60
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  (func (;5;) (type 8) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i32.store offset=236
    local.get 5
    local.get 1
    i32.store offset=232
    local.get 5
    local.get 2
    i32.store offset=228
    local.get 5
    local.get 3
    i32.store offset=216
    local.get 5
    local.get 4
    i32.store offset=220
    local.get 5
    i32.const 0
    i32.store offset=84
    local.get 5
    i32.load offset=216
    local.get 5
    i32.load offset=220
    i32.or
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=236
      i32.load
      i32.store offset=148
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 4
      i32.add
      i32.load
      i32.store offset=144
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 8
      i32.add
      i32.load
      i32.store offset=140
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 12
      i32.add
      i32.load
      i32.store offset=136
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 16
      i32.add
      i32.load
      i32.store offset=132
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 20
      i32.add
      i32.load
      i32.store offset=128
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 24
      i32.add
      i32.load
      i32.store offset=124
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 28
      i32.add
      i32.load
      i32.store offset=120
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 32
      i32.add
      i32.load
      i32.store offset=116
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 36
      i32.add
      i32.load
      i32.store offset=112
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 40
      i32.add
      i32.load
      i32.store offset=108
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 44
      i32.add
      i32.load
      i32.store offset=104
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 48
      i32.add
      i32.load
      i32.store offset=100
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 52
      i32.add
      i32.load
      i32.store offset=96
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 56
      i32.add
      i32.load
      i32.store offset=92
      local.get 5
      local.get 5
      i32.load offset=236
      i32.const 60
      i32.add
      i32.load
      i32.store offset=88
      loop  ;; label = @2
        local.get 5
        i32.load offset=220
        i32.eqz
        local.get 5
        i32.load offset=216
        i32.const 64
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 5
          i32.const 16
          i32.add
          local.tee 0
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 56
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 48
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 40
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 32
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 24
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 16
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 0
          i32.const 8
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 5
          i32.const 0
          i32.store offset=12
          loop  ;; label = @4
            local.get 5
            i32.load offset=216
            local.set 0
            local.get 5
            i32.load offset=220
            local.tee 1
            i32.eqz
            local.get 5
            i32.load offset=12
            local.get 0
            i32.lt_u
            i32.and
            local.get 1
            i32.or
            if  ;; label = @5
              local.get 5
              i32.load offset=12
              local.get 5
              i32.const 16
              i32.add
              i32.add
              local.get 5
              i32.load offset=232
              local.get 5
              i32.load offset=12
              i32.add
              i32.load8_u
              i32.store8
              local.get 5
              local.get 5
              i32.load offset=12
              i32.const 1
              i32.add
              i32.store offset=12
              br 1 (;@4;)
            end
          end
          local.get 5
          local.get 5
          i32.const 16
          i32.add
          local.tee 0
          i32.store offset=232
          local.get 5
          local.get 5
          i32.load offset=228
          i32.store offset=84
          local.get 5
          local.get 0
          i32.store offset=228
        end
        local.get 5
        local.get 5
        i32.load offset=148
        i32.store offset=212
        local.get 5
        local.get 5
        i32.load offset=144
        i32.store offset=208
        local.get 5
        local.get 5
        i32.load offset=140
        i32.store offset=204
        local.get 5
        local.get 5
        i32.load offset=136
        i32.store offset=200
        local.get 5
        local.get 5
        i32.load offset=132
        i32.store offset=196
        local.get 5
        local.get 5
        i32.load offset=128
        i32.store offset=192
        local.get 5
        local.get 5
        i32.load offset=124
        i32.store offset=188
        local.get 5
        local.get 5
        i32.load offset=120
        i32.store offset=184
        local.get 5
        local.get 5
        i32.load offset=116
        i32.store offset=180
        local.get 5
        local.get 5
        i32.load offset=112
        i32.store offset=176
        local.get 5
        local.get 5
        i32.load offset=108
        i32.store offset=172
        local.get 5
        local.get 5
        i32.load offset=104
        i32.store offset=168
        local.get 5
        local.get 5
        i32.load offset=100
        i32.store offset=164
        local.get 5
        local.get 5
        i32.load offset=96
        i32.store offset=160
        local.get 5
        local.get 5
        i32.load offset=92
        i32.store offset=156
        local.get 5
        local.get 5
        i32.load offset=88
        i32.store offset=152
        local.get 5
        i32.const 20
        i32.store offset=12
        loop  ;; label = @3
          local.get 5
          i32.load offset=12
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load offset=212
            local.get 5
            i32.load offset=196
            i32.add
            i32.store offset=212
            local.get 5
            local.get 5
            i32.load offset=164
            local.get 5
            i32.load offset=212
            i32.xor
            i32.const 16
            call 12
            i32.store offset=164
            local.get 5
            local.get 5
            i32.load offset=180
            local.get 5
            i32.load offset=164
            i32.add
            i32.store offset=180
            local.get 5
            local.get 5
            i32.load offset=196
            local.get 5
            i32.load offset=180
            i32.xor
            i32.const 12
            call 12
            i32.store offset=196
            local.get 5
            local.get 5
            i32.load offset=212
            local.get 5
            i32.load offset=196
            i32.add
            i32.store offset=212
            local.get 5
            local.get 5
            i32.load offset=164
            local.get 5
            i32.load offset=212
            i32.xor
            i32.const 8
            call 12
            i32.store offset=164
            local.get 5
            local.get 5
            i32.load offset=180
            local.get 5
            i32.load offset=164
            i32.add
            i32.store offset=180
            local.get 5
            local.get 5
            i32.load offset=196
            local.get 5
            i32.load offset=180
            i32.xor
            i32.const 7
            call 12
            i32.store offset=196
            local.get 5
            local.get 5
            i32.load offset=208
            local.get 5
            i32.load offset=192
            i32.add
            i32.store offset=208
            local.get 5
            local.get 5
            i32.load offset=160
            local.get 5
            i32.load offset=208
            i32.xor
            i32.const 16
            call 12
            i32.store offset=160
            local.get 5
            local.get 5
            i32.load offset=176
            local.get 5
            i32.load offset=160
            i32.add
            i32.store offset=176
            local.get 5
            local.get 5
            i32.load offset=192
            local.get 5
            i32.load offset=176
            i32.xor
            i32.const 12
            call 12
            i32.store offset=192
            local.get 5
            local.get 5
            i32.load offset=208
            local.get 5
            i32.load offset=192
            i32.add
            i32.store offset=208
            local.get 5
            local.get 5
            i32.load offset=160
            local.get 5
            i32.load offset=208
            i32.xor
            i32.const 8
            call 12
            i32.store offset=160
            local.get 5
            local.get 5
            i32.load offset=176
            local.get 5
            i32.load offset=160
            i32.add
            i32.store offset=176
            local.get 5
            local.get 5
            i32.load offset=192
            local.get 5
            i32.load offset=176
            i32.xor
            i32.const 7
            call 12
            i32.store offset=192
            local.get 5
            local.get 5
            i32.load offset=204
            local.get 5
            i32.load offset=188
            i32.add
            i32.store offset=204
            local.get 5
            local.get 5
            i32.load offset=156
            local.get 5
            i32.load offset=204
            i32.xor
            i32.const 16
            call 12
            i32.store offset=156
            local.get 5
            local.get 5
            i32.load offset=172
            local.get 5
            i32.load offset=156
            i32.add
            i32.store offset=172
            local.get 5
            local.get 5
            i32.load offset=188
            local.get 5
            i32.load offset=172
            i32.xor
            i32.const 12
            call 12
            i32.store offset=188
            local.get 5
            local.get 5
            i32.load offset=204
            local.get 5
            i32.load offset=188
            i32.add
            i32.store offset=204
            local.get 5
            local.get 5
            i32.load offset=156
            local.get 5
            i32.load offset=204
            i32.xor
            i32.const 8
            call 12
            i32.store offset=156
            local.get 5
            local.get 5
            i32.load offset=172
            local.get 5
            i32.load offset=156
            i32.add
            i32.store offset=172
            local.get 5
            local.get 5
            i32.load offset=188
            local.get 5
            i32.load offset=172
            i32.xor
            i32.const 7
            call 12
            i32.store offset=188
            local.get 5
            local.get 5
            i32.load offset=200
            local.get 5
            i32.load offset=184
            i32.add
            i32.store offset=200
            local.get 5
            local.get 5
            i32.load offset=152
            local.get 5
            i32.load offset=200
            i32.xor
            i32.const 16
            call 12
            i32.store offset=152
            local.get 5
            local.get 5
            i32.load offset=168
            local.get 5
            i32.load offset=152
            i32.add
            i32.store offset=168
            local.get 5
            local.get 5
            i32.load offset=184
            local.get 5
            i32.load offset=168
            i32.xor
            i32.const 12
            call 12
            i32.store offset=184
            local.get 5
            local.get 5
            i32.load offset=200
            local.get 5
            i32.load offset=184
            i32.add
            i32.store offset=200
            local.get 5
            local.get 5
            i32.load offset=152
            local.get 5
            i32.load offset=200
            i32.xor
            i32.const 8
            call 12
            i32.store offset=152
            local.get 5
            local.get 5
            i32.load offset=168
            local.get 5
            i32.load offset=152
            i32.add
            i32.store offset=168
            local.get 5
            local.get 5
            i32.load offset=184
            local.get 5
            i32.load offset=168
            i32.xor
            i32.const 7
            call 12
            i32.store offset=184
            local.get 5
            local.get 5
            i32.load offset=212
            local.get 5
            i32.load offset=192
            i32.add
            i32.store offset=212
            local.get 5
            local.get 5
            i32.load offset=152
            local.get 5
            i32.load offset=212
            i32.xor
            i32.const 16
            call 12
            i32.store offset=152
            local.get 5
            local.get 5
            i32.load offset=172
            local.get 5
            i32.load offset=152
            i32.add
            i32.store offset=172
            local.get 5
            local.get 5
            i32.load offset=192
            local.get 5
            i32.load offset=172
            i32.xor
            i32.const 12
            call 12
            i32.store offset=192
            local.get 5
            local.get 5
            i32.load offset=212
            local.get 5
            i32.load offset=192
            i32.add
            i32.store offset=212
            local.get 5
            local.get 5
            i32.load offset=152
            local.get 5
            i32.load offset=212
            i32.xor
            i32.const 8
            call 12
            i32.store offset=152
            local.get 5
            local.get 5
            i32.load offset=172
            local.get 5
            i32.load offset=152
            i32.add
            i32.store offset=172
            local.get 5
            local.get 5
            i32.load offset=192
            local.get 5
            i32.load offset=172
            i32.xor
            i32.const 7
            call 12
            i32.store offset=192
            local.get 5
            local.get 5
            i32.load offset=208
            local.get 5
            i32.load offset=188
            i32.add
            i32.store offset=208
            local.get 5
            local.get 5
            i32.load offset=164
            local.get 5
            i32.load offset=208
            i32.xor
            i32.const 16
            call 12
            i32.store offset=164
            local.get 5
            local.get 5
            i32.load offset=168
            local.get 5
            i32.load offset=164
            i32.add
            i32.store offset=168
            local.get 5
            local.get 5
            i32.load offset=188
            local.get 5
            i32.load offset=168
            i32.xor
            i32.const 12
            call 12
            i32.store offset=188
            local.get 5
            local.get 5
            i32.load offset=208
            local.get 5
            i32.load offset=188
            i32.add
            i32.store offset=208
            local.get 5
            local.get 5
            i32.load offset=164
            local.get 5
            i32.load offset=208
            i32.xor
            i32.const 8
            call 12
            i32.store offset=164
            local.get 5
            local.get 5
            i32.load offset=168
            local.get 5
            i32.load offset=164
            i32.add
            i32.store offset=168
            local.get 5
            local.get 5
            i32.load offset=188
            local.get 5
            i32.load offset=168
            i32.xor
            i32.const 7
            call 12
            i32.store offset=188
            local.get 5
            local.get 5
            i32.load offset=204
            local.get 5
            i32.load offset=184
            i32.add
            i32.store offset=204
            local.get 5
            local.get 5
            i32.load offset=160
            local.get 5
            i32.load offset=204
            i32.xor
            i32.const 16
            call 12
            i32.store offset=160
            local.get 5
            local.get 5
            i32.load offset=180
            local.get 5
            i32.load offset=160
            i32.add
            i32.store offset=180
            local.get 5
            local.get 5
            i32.load offset=184
            local.get 5
            i32.load offset=180
            i32.xor
            i32.const 12
            call 12
            i32.store offset=184
            local.get 5
            local.get 5
            i32.load offset=204
            local.get 5
            i32.load offset=184
            i32.add
            i32.store offset=204
            local.get 5
            local.get 5
            i32.load offset=160
            local.get 5
            i32.load offset=204
            i32.xor
            i32.const 8
            call 12
            i32.store offset=160
            local.get 5
            local.get 5
            i32.load offset=180
            local.get 5
            i32.load offset=160
            i32.add
            i32.store offset=180
            local.get 5
            local.get 5
            i32.load offset=184
            local.get 5
            i32.load offset=180
            i32.xor
            i32.const 7
            call 12
            i32.store offset=184
            local.get 5
            local.get 5
            i32.load offset=200
            local.get 5
            i32.load offset=196
            i32.add
            i32.store offset=200
            local.get 5
            local.get 5
            i32.load offset=156
            local.get 5
            i32.load offset=200
            i32.xor
            i32.const 16
            call 12
            i32.store offset=156
            local.get 5
            local.get 5
            i32.load offset=176
            local.get 5
            i32.load offset=156
            i32.add
            i32.store offset=176
            local.get 5
            local.get 5
            i32.load offset=196
            local.get 5
            i32.load offset=176
            i32.xor
            i32.const 12
            call 12
            i32.store offset=196
            local.get 5
            local.get 5
            i32.load offset=200
            local.get 5
            i32.load offset=196
            i32.add
            i32.store offset=200
            local.get 5
            local.get 5
            i32.load offset=156
            local.get 5
            i32.load offset=200
            i32.xor
            i32.const 8
            call 12
            i32.store offset=156
            local.get 5
            local.get 5
            i32.load offset=176
            local.get 5
            i32.load offset=156
            i32.add
            i32.store offset=176
            local.get 5
            local.get 5
            i32.load offset=196
            local.get 5
            i32.load offset=176
            i32.xor
            i32.const 7
            call 12
            i32.store offset=196
            local.get 5
            local.get 5
            i32.load offset=12
            i32.const 2
            i32.sub
            i32.store offset=12
            br 1 (;@3;)
          end
        end
        local.get 5
        local.get 5
        i32.load offset=212
        local.get 5
        i32.load offset=148
        i32.add
        i32.store offset=212
        local.get 5
        local.get 5
        i32.load offset=208
        local.get 5
        i32.load offset=144
        i32.add
        i32.store offset=208
        local.get 5
        local.get 5
        i32.load offset=204
        local.get 5
        i32.load offset=140
        i32.add
        i32.store offset=204
        local.get 5
        local.get 5
        i32.load offset=200
        local.get 5
        i32.load offset=136
        i32.add
        i32.store offset=200
        local.get 5
        local.get 5
        i32.load offset=196
        local.get 5
        i32.load offset=132
        i32.add
        i32.store offset=196
        local.get 5
        local.get 5
        i32.load offset=192
        local.get 5
        i32.load offset=128
        i32.add
        i32.store offset=192
        local.get 5
        local.get 5
        i32.load offset=188
        local.get 5
        i32.load offset=124
        i32.add
        i32.store offset=188
        local.get 5
        local.get 5
        i32.load offset=184
        local.get 5
        i32.load offset=120
        i32.add
        i32.store offset=184
        local.get 5
        local.get 5
        i32.load offset=180
        local.get 5
        i32.load offset=116
        i32.add
        i32.store offset=180
        local.get 5
        local.get 5
        i32.load offset=176
        local.get 5
        i32.load offset=112
        i32.add
        i32.store offset=176
        local.get 5
        local.get 5
        i32.load offset=172
        local.get 5
        i32.load offset=108
        i32.add
        i32.store offset=172
        local.get 5
        local.get 5
        i32.load offset=168
        local.get 5
        i32.load offset=104
        i32.add
        i32.store offset=168
        local.get 5
        local.get 5
        i32.load offset=164
        local.get 5
        i32.load offset=100
        i32.add
        i32.store offset=164
        local.get 5
        local.get 5
        i32.load offset=160
        local.get 5
        i32.load offset=96
        i32.add
        i32.store offset=160
        local.get 5
        local.get 5
        i32.load offset=156
        local.get 5
        i32.load offset=92
        i32.add
        i32.store offset=156
        local.get 5
        local.get 5
        i32.load offset=152
        local.get 5
        i32.load offset=88
        i32.add
        i32.store offset=152
        local.get 5
        local.get 5
        i32.load offset=212
        local.get 5
        i32.load offset=232
        call 11
        i32.xor
        i32.store offset=212
        local.get 5
        local.get 5
        i32.load offset=208
        local.get 5
        i32.load offset=232
        i32.const 4
        i32.add
        call 11
        i32.xor
        i32.store offset=208
        local.get 5
        local.get 5
        i32.load offset=204
        local.get 5
        i32.load offset=232
        i32.const 8
        i32.add
        call 11
        i32.xor
        i32.store offset=204
        local.get 5
        local.get 5
        i32.load offset=200
        local.get 5
        i32.load offset=232
        i32.const 12
        i32.add
        call 11
        i32.xor
        i32.store offset=200
        local.get 5
        local.get 5
        i32.load offset=196
        local.get 5
        i32.load offset=232
        i32.const 16
        i32.add
        call 11
        i32.xor
        i32.store offset=196
        local.get 5
        local.get 5
        i32.load offset=192
        local.get 5
        i32.load offset=232
        i32.const 20
        i32.add
        call 11
        i32.xor
        i32.store offset=192
        local.get 5
        local.get 5
        i32.load offset=188
        local.get 5
        i32.load offset=232
        i32.const 24
        i32.add
        call 11
        i32.xor
        i32.store offset=188
        local.get 5
        local.get 5
        i32.load offset=184
        local.get 5
        i32.load offset=232
        i32.const 28
        i32.add
        call 11
        i32.xor
        i32.store offset=184
        local.get 5
        local.get 5
        i32.load offset=180
        local.get 5
        i32.load offset=232
        i32.const 32
        i32.add
        call 11
        i32.xor
        i32.store offset=180
        local.get 5
        local.get 5
        i32.load offset=176
        local.get 5
        i32.load offset=232
        i32.const 36
        i32.add
        call 11
        i32.xor
        i32.store offset=176
        local.get 5
        local.get 5
        i32.load offset=172
        local.get 5
        i32.load offset=232
        i32.const 40
        i32.add
        call 11
        i32.xor
        i32.store offset=172
        local.get 5
        local.get 5
        i32.load offset=168
        local.get 5
        i32.load offset=232
        i32.const 44
        i32.add
        call 11
        i32.xor
        i32.store offset=168
        local.get 5
        local.get 5
        i32.load offset=164
        local.get 5
        i32.load offset=232
        i32.const 48
        i32.add
        call 11
        i32.xor
        i32.store offset=164
        local.get 5
        local.get 5
        i32.load offset=160
        local.get 5
        i32.load offset=232
        i32.const 52
        i32.add
        call 11
        i32.xor
        i32.store offset=160
        local.get 5
        local.get 5
        i32.load offset=156
        local.get 5
        i32.load offset=232
        i32.const 56
        i32.add
        call 11
        i32.xor
        i32.store offset=156
        local.get 5
        local.get 5
        i32.load offset=152
        local.get 5
        i32.load offset=232
        i32.const 60
        i32.add
        call 11
        i32.xor
        i32.store offset=152
        local.get 5
        local.get 5
        i32.load offset=100
        i32.const 1
        i32.add
        i32.store offset=100
        local.get 5
        i32.load offset=100
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load offset=96
          i32.const 1
          i32.add
          i32.store offset=96
        end
        local.get 5
        i32.load offset=228
        local.get 5
        i32.load offset=212
        call 9
        local.get 5
        i32.load offset=228
        i32.const 4
        i32.add
        local.get 5
        i32.load offset=208
        call 9
        local.get 5
        i32.load offset=228
        i32.const 8
        i32.add
        local.get 5
        i32.load offset=204
        call 9
        local.get 5
        i32.load offset=228
        i32.const 12
        i32.add
        local.get 5
        i32.load offset=200
        call 9
        local.get 5
        i32.load offset=228
        i32.const 16
        i32.add
        local.get 5
        i32.load offset=196
        call 9
        local.get 5
        i32.load offset=228
        i32.const 20
        i32.add
        local.get 5
        i32.load offset=192
        call 9
        local.get 5
        i32.load offset=228
        i32.const 24
        i32.add
        local.get 5
        i32.load offset=188
        call 9
        local.get 5
        i32.load offset=228
        i32.const 28
        i32.add
        local.get 5
        i32.load offset=184
        call 9
        local.get 5
        i32.load offset=228
        i32.const 32
        i32.add
        local.get 5
        i32.load offset=180
        call 9
        local.get 5
        i32.load offset=228
        i32.const 36
        i32.add
        local.get 5
        i32.load offset=176
        call 9
        local.get 5
        i32.load offset=228
        i32.const 40
        i32.add
        local.get 5
        i32.load offset=172
        call 9
        local.get 5
        i32.load offset=228
        i32.const 44
        i32.add
        local.get 5
        i32.load offset=168
        call 9
        local.get 5
        i32.load offset=228
        i32.const 48
        i32.add
        local.get 5
        i32.load offset=164
        call 9
        local.get 5
        i32.load offset=228
        i32.const 52
        i32.add
        local.get 5
        i32.load offset=160
        call 9
        local.get 5
        i32.load offset=228
        i32.const 56
        i32.add
        local.get 5
        i32.load offset=156
        call 9
        local.get 5
        i32.load offset=228
        i32.const 60
        i32.add
        local.get 5
        i32.load offset=152
        call 9
        local.get 5
        i32.load offset=216
        local.set 0
        local.get 5
        i32.load offset=220
        i32.eqz
        local.get 0
        i32.const 64
        i32.le_u
        i32.and
        if  ;; label = @3
          local.get 5
          i32.load offset=220
          i32.eqz
          local.get 5
          i32.load offset=216
          i32.const 64
          i32.lt_u
          i32.and
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store offset=12
            loop  ;; label = @5
              local.get 5
              i32.load offset=220
              drop
              local.get 5
              i32.load offset=216
              local.get 5
              i32.load offset=12
              i32.gt_u
              if  ;; label = @6
                local.get 5
                i32.load offset=84
                local.get 5
                i32.load offset=12
                i32.add
                local.get 5
                i32.load offset=228
                local.get 5
                i32.load offset=12
                i32.add
                i32.load8_u
                i32.store8
                local.get 5
                local.get 5
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                br 1 (;@5;)
              end
            end
          end
          local.get 5
          i32.load offset=236
          i32.const 48
          i32.add
          local.get 5
          i32.load offset=100
          i32.store
          local.get 5
          i32.load offset=236
          i32.const 52
          i32.add
          local.get 5
          i32.load offset=96
          i32.store
        else
          local.get 5
          i32.load offset=220
          i32.const 1
          i32.sub
          local.set 0
          local.get 5
          i32.load offset=216
          i32.const -64
          i32.add
          local.tee 1
          drop
          local.get 5
          local.get 1
          i32.store offset=216
          local.get 5
          local.get 1
          i32.const -64
          i32.lt_u
          if (result i32)  ;; label = @4
            local.get 0
            i32.const 1
            i32.add
          else
            local.get 0
          end
          i32.store offset=220
          local.get 5
          local.get 5
          i32.load offset=228
          i32.const -64
          i32.sub
          i32.store offset=228
          local.get 5
          local.get 5
          i32.load offset=232
          i32.const -64
          i32.sub
          i32.store offset=232
          br 1 (;@2;)
        end
      end
    end
    local.get 5
    i32.const 240
    i32.add
    global.set 0)
  (func (;6;) (type 0) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i32.store offset=88
    local.get 5
    local.get 1
    i32.store offset=80
    local.get 5
    local.get 2
    i32.store offset=84
    local.get 5
    local.get 3
    i32.store offset=76
    local.get 5
    local.get 4
    i32.store offset=72
    block  ;; label = @1
      local.get 5
      i32.load offset=80
      local.get 5
      i32.load offset=84
      i32.or
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 5
      i32.const 8
      i32.add
      local.tee 0
      local.get 5
      i32.load offset=72
      call 3
      local.get 0
      local.get 5
      i32.load offset=76
      i32.const 0
      call 7
      local.get 5
      i32.load offset=88
      local.get 5
      i32.load offset=84
      drop
      local.get 5
      i32.load offset=80
      call 15
      local.get 0
      local.get 5
      i32.load offset=88
      local.get 5
      i32.load offset=88
      local.get 5
      i32.load offset=80
      local.get 5
      i32.load offset=84
      call 5
      local.get 0
      call 0
    end
    local.get 5
    i32.const 0
    i32.store offset=92
    local.get 5
    i32.load offset=92
    local.set 0
    local.get 5
    i32.const 96
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;7;) (type 5) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    i32.load offset=4
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=4
      call 11
    else
      i32.const 0
    end
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 48
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.load offset=8
    call 11
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 52
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.load offset=8
    i32.const 4
    i32.add
    call 11
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 56
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.load offset=8
    i32.const 8
    i32.add
    call 11
    local.set 0
    local.get 3
    i32.load offset=12
    i32.const 60
    i32.add
    local.get 0
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  (func (;8;) (type 6) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 0
    i32.store offset=120
    local.get 8
    local.get 1
    i32.store offset=116
    local.get 8
    local.get 2
    i32.store offset=104
    local.get 8
    local.get 3
    i32.store offset=108
    local.get 8
    local.get 4
    i32.store offset=100
    local.get 8
    local.get 5
    i32.store offset=88
    local.get 8
    local.get 6
    i32.store offset=92
    local.get 8
    local.get 7
    i32.store offset=84
    block  ;; label = @1
      local.get 8
      i32.load offset=104
      local.get 8
      i32.load offset=108
      i32.or
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 8
      i32.load offset=92
      local.set 3
      local.get 8
      i32.load offset=88
      local.set 1
      i32.const 0
      local.set 0
      local.get 3
      local.set 1
      local.get 8
      local.get 1
      i32.store offset=4
      local.get 8
      local.get 8
      i32.load offset=92
      drop
      local.get 8
      i32.load offset=88
      i32.store
      local.get 8
      i32.const 8
      i32.add
      local.tee 1
      local.get 8
      i32.load
      call 9
      local.get 1
      i32.const 4
      i32.add
      local.get 8
      i32.load offset=4
      call 9
      local.get 8
      i32.const 16
      i32.add
      local.tee 0
      local.get 8
      i32.load offset=84
      call 3
      local.get 0
      local.get 8
      i32.load offset=100
      local.get 1
      call 4
      local.get 0
      local.get 8
      i32.load offset=116
      local.get 8
      i32.load offset=120
      local.get 8
      i32.load offset=104
      local.get 8
      i32.load offset=108
      call 5
      local.get 0
      call 0
    end
    local.get 8
    i32.const 0
    i32.store offset=124
    local.get 8
    i32.load offset=124
    local.set 0
    local.get 8
    i32.const 128
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;9;) (type 1) (param i32 i32)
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
  (func (;10;) (type 9) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 0
    i32.store offset=104
    local.get 7
    local.get 1
    i32.store offset=100
    local.get 7
    local.get 2
    i32.store offset=88
    local.get 7
    local.get 3
    i32.store offset=92
    local.get 7
    local.get 4
    i32.store offset=84
    local.get 7
    local.get 5
    i32.store offset=80
    local.get 7
    local.get 6
    i32.store offset=76
    block  ;; label = @1
      local.get 7
      i32.load offset=88
      local.get 7
      i32.load offset=92
      i32.or
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 7
      i32.const 4
      i32.add
      local.tee 1
      local.get 7
      i32.load offset=80
      call 9
      local.get 7
      i32.const 8
      i32.add
      local.tee 0
      local.get 7
      i32.load offset=76
      call 3
      local.get 0
      local.get 7
      i32.load offset=84
      local.get 1
      call 7
      local.get 0
      local.get 7
      i32.load offset=100
      local.get 7
      i32.load offset=104
      local.get 7
      i32.load offset=88
      local.get 7
      i32.load offset=92
      call 5
      local.get 0
      call 0
    end
    local.get 7
    i32.const 0
    i32.store offset=108
    local.get 7
    i32.load offset=108
    local.set 0
    local.get 7
    i32.const 112
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;11;) (type 2) (param i32) (result i32)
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
  (func (;12;) (type 10) (param i32 i32) (result i32)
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
  (func (;13;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 1234567789
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 336
        i32.store offset=28
        local.get 1
        i32.const 160
        i32.store offset=16
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.const 288
        i32.store offset=12
        local.get 1
        i32.const 256
        i32.store offset=8
        local.get 1
        i32.load offset=16
        drop
        local.get 1
        i32.load offset=20
        if  ;; label = @3
          call 1
          unreachable
        end
        local.get 1
        i32.load offset=28
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=20
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        i32.const 312
        i32.load
        i32.load
        call_indirect (type 0)
        local.set 2
        local.get 1
        i32.const 32
        i32.add
        global.set 0
        local.get 2
        if  ;; label = @3
          i32.const -1
          return
        end
        global.get 0
        i32.const 32
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 496
        i32.store offset=28
        local.get 1
        i32.const 336
        i32.store offset=24
        local.get 1
        i32.const 160
        i32.store offset=16
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.const 288
        i32.store offset=12
        local.get 1
        i32.const 256
        i32.store offset=8
        local.get 1
        i32.load offset=16
        drop
        local.get 1
        i32.load offset=20
        if  ;; label = @3
          call 1
          unreachable
        end
        local.get 1
        i32.load offset=28
        local.get 1
        i32.load offset=24
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=20
        local.get 1
        i32.load offset=12
        i32.const 0
        i32.const 0
        local.get 1
        i32.load offset=8
        i32.const 312
        i32.load
        i32.load offset=8
        call_indirect (type 6)
        local.set 2
        local.get 1
        i32.const 32
        i32.add
        global.set 0
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 0
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
      end
      i32.const -3
      local.set 3
    end
    local.get 3
    return)
  (func (;14;) (type 7) (result i32)
    i32.const 656
    return)
  (func (;15;) (type 1) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8
      local.get 0
      local.get 1
      i32.add
      local.tee 2
      i32.const 1
      i32.sub
      i32.const 0
      i32.store8
      local.get 1
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=2
      local.get 0
      i32.const 0
      i32.store8 offset=1
      local.get 2
      i32.const 3
      i32.sub
      i32.const 0
      i32.store8
      local.get 2
      i32.const 2
      i32.sub
      i32.const 0
      i32.store8
      local.get 1
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=3
      local.get 2
      i32.const 4
      i32.sub
      i32.const 0
      i32.store8
      local.get 1
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 0
      i32.sub
      i32.const 3
      i32.and
      local.tee 2
      i32.add
      local.tee 0
      i32.const 0
      i32.store
      local.get 0
      local.get 1
      local.get 2
      i32.sub
      i32.const -4
      i32.and
      local.tee 2
      i32.add
      local.tee 1
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
      local.get 2
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 1
      i32.const 8
      i32.sub
      i32.const 0
      i32.store
      local.get 1
      i32.const 12
      i32.sub
      i32.const 0
      i32.store
      local.get 2
      i32.const 25
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 16
      i32.sub
      i32.const 0
      i32.store
      local.get 1
      i32.const 20
      i32.sub
      i32.const 0
      i32.store
      local.get 1
      i32.const 24
      i32.sub
      i32.const 0
      i32.store
      local.get 1
      i32.const 28
      i32.sub
      i32.const 0
      i32.store
      local.get 2
      local.get 0
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee 2
      i32.sub
      local.tee 1
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 0
        i32.const 0
        i32.store offset=16
        local.get 0
        i32.const 0
        i32.store offset=20
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.const 0
        i32.store
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        i32.const 32
        i32.add
        local.set 0
        local.get 1
        i32.const 32
        i32.sub
        local.tee 1
        i32.const 31
        i32.gt_u
        br_if 0 (;@2;)
      end
    end)
  (func (;16;) (type 7) (result i32)
    global.get 0
    return)
  (func (;17;) (type 3) (param i32)
    local.get 0
    global.set 0)
  (func (;18;) (type 2) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0
    return)
  (table (;0;) 5 5 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 8864))
  (global (;1;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 13))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 14))
  (export "stackSave" (func 16))
  (export "stackRestore" (func 17))
  (export "stackAlloc" (func 18))
  (elem (;0;) (i32.const 1) func 2 6 8 10)
  (data (;0;) (i32.const 296) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00(\01"))
