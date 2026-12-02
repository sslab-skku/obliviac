(module
  (type $t0 (func (param i32 i32)))
  (type $t1 (func (param i32) (result i32)))
  (type $t2 (func (param i32)))
  (type $t3 (func (param i32 i32 i32 i32 i32) (result i32)))
  (type $t4 (func (param i32 i32 i32)))
  (type $t5 (func (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type $t6 (func (param i32 i32) (result i32)))
  (type $t7 (func (result i32)))
  (type $t8 (func (param i32 i32 i32 i32 i32)))
  (type $t9 (func (param i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type $t10 (func))
  (func $f0 (type $t2) (param $p0 i32)
    (local $l1 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    global.set $g0
    local.get $l1
    local.get $p0
    i32.store offset=12
    local.get $l1
    i32.const 64
    i32.store offset=8
    local.get $l1
    i32.load offset=12
    local.get $l1
    i32.load offset=8
    call $f15
    local.get $l1
    i32.const 16
    i32.add
    global.set $g0)
  (func $f1 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32)
    global.get $g0
    i32.const 96
    i32.sub
    local.tee $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=88
    local.get $l5
    local.get $p1
    i32.store offset=80
    local.get $l5
    local.get $p2
    i32.store offset=84
    local.get $l5
    local.get $p3
    i32.store offset=76
    local.get $l5
    local.get $p4
    i32.store offset=72
    block $B0
      local.get $l5
      i32.load offset=80
      local.get $l5
      i32.load offset=84
      i32.or
      i32.eqz
      if $I1
        br $B0
      end
      local.get $l5
      i32.const 8
      i32.add
      local.tee $p0
      local.get $l5
      i32.load offset=72
      call $f2
      local.get $p0
      local.get $l5
      i32.load offset=76
      i32.const 0
      call $f3
      local.get $l5
      i32.load offset=88
      local.get $l5
      i32.load offset=84
      drop
      local.get $l5
      i32.load offset=80
      call $f15
      local.get $p0
      local.get $l5
      i32.load offset=88
      local.get $l5
      i32.load offset=88
      local.get $l5
      i32.load offset=80
      local.get $l5
      i32.load offset=84
      call $f4
      local.get $p0
      call $f0
    end
    local.get $l5
    i32.const 0
    i32.store offset=92
    local.get $l5
    i32.load offset=92
    local.set $p0
    local.get $l5
    i32.const 96
    i32.add
    global.set $g0
    local.get $p0
    return)
  (func $f2 (type $t0) (param $p0 i32) (param $p1 i32)
    (local $l2 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $p0
    i32.store offset=12
    local.get $l2
    local.get $p1
    i32.store offset=8
    local.get $l2
    i32.load offset=12
    i32.const 1634760805
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 4
    i32.add
    i32.const 857760878
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 8
    i32.add
    i32.const 2036477234
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 12
    i32.add
    i32.const 1797285236
    i32.store
    local.get $l2
    i32.load offset=8
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 16
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 4
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 20
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 8
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 24
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 12
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 28
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 16
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 32
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 20
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 36
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 24
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 40
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 28
    i32.add
    call $f10
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 44
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0)
  (func $f3 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32)
    (local $l3 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    local.get $p0
    i32.store offset=12
    local.get $l3
    local.get $p1
    i32.store offset=8
    local.get $l3
    local.get $p2
    i32.store offset=4
    local.get $l3
    i32.load offset=4
    if $I0 (result i32)
      local.get $l3
      i32.load offset=4
      call $f10
    else
      i32.const 0
    end
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 48
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.load offset=4
    if $I1 (result i32)
      local.get $l3
      i32.load offset=4
      i32.const 4
      i32.add
      call $f10
    else
      i32.const 0
    end
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 52
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.load offset=8
    call $f10
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 56
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.load offset=8
    i32.const 4
    i32.add
    call $f10
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 60
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0)
  (func $f4 (type $t8) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32)
    (local $l5 i32)
    global.get $g0
    i32.const 240
    i32.sub
    local.tee $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=236
    local.get $l5
    local.get $p1
    i32.store offset=232
    local.get $l5
    local.get $p2
    i32.store offset=228
    local.get $l5
    local.get $p3
    i32.store offset=216
    local.get $l5
    local.get $p4
    i32.store offset=220
    local.get $l5
    i32.const 0
    i32.store offset=84
    local.get $l5
    i32.load offset=216
    local.get $l5
    i32.load offset=220
    i32.or
    if $I0
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.load
      i32.store offset=148
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 4
      i32.add
      i32.load
      i32.store offset=144
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 8
      i32.add
      i32.load
      i32.store offset=140
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 12
      i32.add
      i32.load
      i32.store offset=136
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 16
      i32.add
      i32.load
      i32.store offset=132
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 20
      i32.add
      i32.load
      i32.store offset=128
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 24
      i32.add
      i32.load
      i32.store offset=124
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 28
      i32.add
      i32.load
      i32.store offset=120
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 32
      i32.add
      i32.load
      i32.store offset=116
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 36
      i32.add
      i32.load
      i32.store offset=112
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 40
      i32.add
      i32.load
      i32.store offset=108
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 44
      i32.add
      i32.load
      i32.store offset=104
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 48
      i32.add
      i32.load
      i32.store offset=100
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 52
      i32.add
      i32.load
      i32.store offset=96
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 56
      i32.add
      i32.load
      i32.store offset=92
      local.get $l5
      local.get $l5
      i32.load offset=236
      i32.const 60
      i32.add
      i32.load
      i32.store offset=88
      loop $L1
        local.get $l5
        i32.load offset=220
        i32.eqz
        local.get $l5
        i32.load offset=216
        i32.const 64
        i32.lt_u
        i32.and
        if $I2
          local.get $l5
          i32.const 16
          i32.add
          local.tee $p0
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 56
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 48
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 40
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 32
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 24
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 16
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $p0
          i32.const 8
          i32.add
          local.tee $p1
          i32.const 0
          i32.store
          local.get $p1
          i32.const 0
          i32.store offset=4
          local.get $l5
          i32.const 0
          i32.store offset=12
          loop $L3
            local.get $l5
            i32.load offset=216
            local.set $p0
            local.get $l5
            i32.load offset=220
            local.tee $p1
            i32.eqz
            local.get $l5
            i32.load offset=12
            local.get $p0
            i32.lt_u
            i32.and
            local.get $p1
            i32.or
            if $I4
              local.get $l5
              i32.load offset=12
              local.get $l5
              i32.const 16
              i32.add
              i32.add
              local.get $l5
              i32.load offset=232
              local.get $l5
              i32.load offset=12
              i32.add
              i32.load8_u
              i32.store8
              local.get $l5
              local.get $l5
              i32.load offset=12
              i32.const 1
              i32.add
              i32.store offset=12
              br $L3
            end
          end
          local.get $l5
          local.get $l5
          i32.const 16
          i32.add
          local.tee $p0
          i32.store offset=232
          local.get $l5
          local.get $l5
          i32.load offset=228
          i32.store offset=84
          local.get $l5
          local.get $p0
          i32.store offset=228
        end
        local.get $l5
        local.get $l5
        i32.load offset=148
        i32.store offset=212
        local.get $l5
        local.get $l5
        i32.load offset=144
        i32.store offset=208
        local.get $l5
        local.get $l5
        i32.load offset=140
        i32.store offset=204
        local.get $l5
        local.get $l5
        i32.load offset=136
        i32.store offset=200
        local.get $l5
        local.get $l5
        i32.load offset=132
        i32.store offset=196
        local.get $l5
        local.get $l5
        i32.load offset=128
        i32.store offset=192
        local.get $l5
        local.get $l5
        i32.load offset=124
        i32.store offset=188
        local.get $l5
        local.get $l5
        i32.load offset=120
        i32.store offset=184
        local.get $l5
        local.get $l5
        i32.load offset=116
        i32.store offset=180
        local.get $l5
        local.get $l5
        i32.load offset=112
        i32.store offset=176
        local.get $l5
        local.get $l5
        i32.load offset=108
        i32.store offset=172
        local.get $l5
        local.get $l5
        i32.load offset=104
        i32.store offset=168
        local.get $l5
        local.get $l5
        i32.load offset=100
        i32.store offset=164
        local.get $l5
        local.get $l5
        i32.load offset=96
        i32.store offset=160
        local.get $l5
        local.get $l5
        i32.load offset=92
        i32.store offset=156
        local.get $l5
        local.get $l5
        i32.load offset=88
        i32.store offset=152
        local.get $l5
        i32.const 20
        i32.store offset=12
        loop $L5
          local.get $l5
          i32.load offset=12
          if $I6
            local.get $l5
            local.get $l5
            i32.load offset=212
            local.get $l5
            i32.load offset=196
            i32.add
            i32.store offset=212
            local.get $l5
            local.get $l5
            i32.load offset=164
            local.get $l5
            i32.load offset=212
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=164
            local.get $l5
            local.get $l5
            i32.load offset=180
            local.get $l5
            i32.load offset=164
            i32.add
            i32.store offset=180
            local.get $l5
            local.get $l5
            i32.load offset=196
            local.get $l5
            i32.load offset=180
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=196
            local.get $l5
            local.get $l5
            i32.load offset=212
            local.get $l5
            i32.load offset=196
            i32.add
            i32.store offset=212
            local.get $l5
            local.get $l5
            i32.load offset=164
            local.get $l5
            i32.load offset=212
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=164
            local.get $l5
            local.get $l5
            i32.load offset=180
            local.get $l5
            i32.load offset=164
            i32.add
            i32.store offset=180
            local.get $l5
            local.get $l5
            i32.load offset=196
            local.get $l5
            i32.load offset=180
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=196
            local.get $l5
            local.get $l5
            i32.load offset=208
            local.get $l5
            i32.load offset=192
            i32.add
            i32.store offset=208
            local.get $l5
            local.get $l5
            i32.load offset=160
            local.get $l5
            i32.load offset=208
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=160
            local.get $l5
            local.get $l5
            i32.load offset=176
            local.get $l5
            i32.load offset=160
            i32.add
            i32.store offset=176
            local.get $l5
            local.get $l5
            i32.load offset=192
            local.get $l5
            i32.load offset=176
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=192
            local.get $l5
            local.get $l5
            i32.load offset=208
            local.get $l5
            i32.load offset=192
            i32.add
            i32.store offset=208
            local.get $l5
            local.get $l5
            i32.load offset=160
            local.get $l5
            i32.load offset=208
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=160
            local.get $l5
            local.get $l5
            i32.load offset=176
            local.get $l5
            i32.load offset=160
            i32.add
            i32.store offset=176
            local.get $l5
            local.get $l5
            i32.load offset=192
            local.get $l5
            i32.load offset=176
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=192
            local.get $l5
            local.get $l5
            i32.load offset=204
            local.get $l5
            i32.load offset=188
            i32.add
            i32.store offset=204
            local.get $l5
            local.get $l5
            i32.load offset=156
            local.get $l5
            i32.load offset=204
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=156
            local.get $l5
            local.get $l5
            i32.load offset=172
            local.get $l5
            i32.load offset=156
            i32.add
            i32.store offset=172
            local.get $l5
            local.get $l5
            i32.load offset=188
            local.get $l5
            i32.load offset=172
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=188
            local.get $l5
            local.get $l5
            i32.load offset=204
            local.get $l5
            i32.load offset=188
            i32.add
            i32.store offset=204
            local.get $l5
            local.get $l5
            i32.load offset=156
            local.get $l5
            i32.load offset=204
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=156
            local.get $l5
            local.get $l5
            i32.load offset=172
            local.get $l5
            i32.load offset=156
            i32.add
            i32.store offset=172
            local.get $l5
            local.get $l5
            i32.load offset=188
            local.get $l5
            i32.load offset=172
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=188
            local.get $l5
            local.get $l5
            i32.load offset=200
            local.get $l5
            i32.load offset=184
            i32.add
            i32.store offset=200
            local.get $l5
            local.get $l5
            i32.load offset=152
            local.get $l5
            i32.load offset=200
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=152
            local.get $l5
            local.get $l5
            i32.load offset=168
            local.get $l5
            i32.load offset=152
            i32.add
            i32.store offset=168
            local.get $l5
            local.get $l5
            i32.load offset=184
            local.get $l5
            i32.load offset=168
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=184
            local.get $l5
            local.get $l5
            i32.load offset=200
            local.get $l5
            i32.load offset=184
            i32.add
            i32.store offset=200
            local.get $l5
            local.get $l5
            i32.load offset=152
            local.get $l5
            i32.load offset=200
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=152
            local.get $l5
            local.get $l5
            i32.load offset=168
            local.get $l5
            i32.load offset=152
            i32.add
            i32.store offset=168
            local.get $l5
            local.get $l5
            i32.load offset=184
            local.get $l5
            i32.load offset=168
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=184
            local.get $l5
            local.get $l5
            i32.load offset=212
            local.get $l5
            i32.load offset=192
            i32.add
            i32.store offset=212
            local.get $l5
            local.get $l5
            i32.load offset=152
            local.get $l5
            i32.load offset=212
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=152
            local.get $l5
            local.get $l5
            i32.load offset=172
            local.get $l5
            i32.load offset=152
            i32.add
            i32.store offset=172
            local.get $l5
            local.get $l5
            i32.load offset=192
            local.get $l5
            i32.load offset=172
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=192
            local.get $l5
            local.get $l5
            i32.load offset=212
            local.get $l5
            i32.load offset=192
            i32.add
            i32.store offset=212
            local.get $l5
            local.get $l5
            i32.load offset=152
            local.get $l5
            i32.load offset=212
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=152
            local.get $l5
            local.get $l5
            i32.load offset=172
            local.get $l5
            i32.load offset=152
            i32.add
            i32.store offset=172
            local.get $l5
            local.get $l5
            i32.load offset=192
            local.get $l5
            i32.load offset=172
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=192
            local.get $l5
            local.get $l5
            i32.load offset=208
            local.get $l5
            i32.load offset=188
            i32.add
            i32.store offset=208
            local.get $l5
            local.get $l5
            i32.load offset=164
            local.get $l5
            i32.load offset=208
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=164
            local.get $l5
            local.get $l5
            i32.load offset=168
            local.get $l5
            i32.load offset=164
            i32.add
            i32.store offset=168
            local.get $l5
            local.get $l5
            i32.load offset=188
            local.get $l5
            i32.load offset=168
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=188
            local.get $l5
            local.get $l5
            i32.load offset=208
            local.get $l5
            i32.load offset=188
            i32.add
            i32.store offset=208
            local.get $l5
            local.get $l5
            i32.load offset=164
            local.get $l5
            i32.load offset=208
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=164
            local.get $l5
            local.get $l5
            i32.load offset=168
            local.get $l5
            i32.load offset=164
            i32.add
            i32.store offset=168
            local.get $l5
            local.get $l5
            i32.load offset=188
            local.get $l5
            i32.load offset=168
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=188
            local.get $l5
            local.get $l5
            i32.load offset=204
            local.get $l5
            i32.load offset=184
            i32.add
            i32.store offset=204
            local.get $l5
            local.get $l5
            i32.load offset=160
            local.get $l5
            i32.load offset=204
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=160
            local.get $l5
            local.get $l5
            i32.load offset=180
            local.get $l5
            i32.load offset=160
            i32.add
            i32.store offset=180
            local.get $l5
            local.get $l5
            i32.load offset=184
            local.get $l5
            i32.load offset=180
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=184
            local.get $l5
            local.get $l5
            i32.load offset=204
            local.get $l5
            i32.load offset=184
            i32.add
            i32.store offset=204
            local.get $l5
            local.get $l5
            i32.load offset=160
            local.get $l5
            i32.load offset=204
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=160
            local.get $l5
            local.get $l5
            i32.load offset=180
            local.get $l5
            i32.load offset=160
            i32.add
            i32.store offset=180
            local.get $l5
            local.get $l5
            i32.load offset=184
            local.get $l5
            i32.load offset=180
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=184
            local.get $l5
            local.get $l5
            i32.load offset=200
            local.get $l5
            i32.load offset=196
            i32.add
            i32.store offset=200
            local.get $l5
            local.get $l5
            i32.load offset=156
            local.get $l5
            i32.load offset=200
            i32.xor
            i32.const 16
            call $f11
            i32.store offset=156
            local.get $l5
            local.get $l5
            i32.load offset=176
            local.get $l5
            i32.load offset=156
            i32.add
            i32.store offset=176
            local.get $l5
            local.get $l5
            i32.load offset=196
            local.get $l5
            i32.load offset=176
            i32.xor
            i32.const 12
            call $f11
            i32.store offset=196
            local.get $l5
            local.get $l5
            i32.load offset=200
            local.get $l5
            i32.load offset=196
            i32.add
            i32.store offset=200
            local.get $l5
            local.get $l5
            i32.load offset=156
            local.get $l5
            i32.load offset=200
            i32.xor
            i32.const 8
            call $f11
            i32.store offset=156
            local.get $l5
            local.get $l5
            i32.load offset=176
            local.get $l5
            i32.load offset=156
            i32.add
            i32.store offset=176
            local.get $l5
            local.get $l5
            i32.load offset=196
            local.get $l5
            i32.load offset=176
            i32.xor
            i32.const 7
            call $f11
            i32.store offset=196
            local.get $l5
            local.get $l5
            i32.load offset=12
            i32.const 2
            i32.sub
            i32.store offset=12
            br $L5
          end
        end
        local.get $l5
        local.get $l5
        i32.load offset=212
        local.get $l5
        i32.load offset=148
        i32.add
        i32.store offset=212
        local.get $l5
        local.get $l5
        i32.load offset=208
        local.get $l5
        i32.load offset=144
        i32.add
        i32.store offset=208
        local.get $l5
        local.get $l5
        i32.load offset=204
        local.get $l5
        i32.load offset=140
        i32.add
        i32.store offset=204
        local.get $l5
        local.get $l5
        i32.load offset=200
        local.get $l5
        i32.load offset=136
        i32.add
        i32.store offset=200
        local.get $l5
        local.get $l5
        i32.load offset=196
        local.get $l5
        i32.load offset=132
        i32.add
        i32.store offset=196
        local.get $l5
        local.get $l5
        i32.load offset=192
        local.get $l5
        i32.load offset=128
        i32.add
        i32.store offset=192
        local.get $l5
        local.get $l5
        i32.load offset=188
        local.get $l5
        i32.load offset=124
        i32.add
        i32.store offset=188
        local.get $l5
        local.get $l5
        i32.load offset=184
        local.get $l5
        i32.load offset=120
        i32.add
        i32.store offset=184
        local.get $l5
        local.get $l5
        i32.load offset=180
        local.get $l5
        i32.load offset=116
        i32.add
        i32.store offset=180
        local.get $l5
        local.get $l5
        i32.load offset=176
        local.get $l5
        i32.load offset=112
        i32.add
        i32.store offset=176
        local.get $l5
        local.get $l5
        i32.load offset=172
        local.get $l5
        i32.load offset=108
        i32.add
        i32.store offset=172
        local.get $l5
        local.get $l5
        i32.load offset=168
        local.get $l5
        i32.load offset=104
        i32.add
        i32.store offset=168
        local.get $l5
        local.get $l5
        i32.load offset=164
        local.get $l5
        i32.load offset=100
        i32.add
        i32.store offset=164
        local.get $l5
        local.get $l5
        i32.load offset=160
        local.get $l5
        i32.load offset=96
        i32.add
        i32.store offset=160
        local.get $l5
        local.get $l5
        i32.load offset=156
        local.get $l5
        i32.load offset=92
        i32.add
        i32.store offset=156
        local.get $l5
        local.get $l5
        i32.load offset=152
        local.get $l5
        i32.load offset=88
        i32.add
        i32.store offset=152
        local.get $l5
        local.get $l5
        i32.load offset=212
        local.get $l5
        i32.load offset=232
        call $f10
        i32.xor
        i32.store offset=212
        local.get $l5
        local.get $l5
        i32.load offset=208
        local.get $l5
        i32.load offset=232
        i32.const 4
        i32.add
        call $f10
        i32.xor
        i32.store offset=208
        local.get $l5
        local.get $l5
        i32.load offset=204
        local.get $l5
        i32.load offset=232
        i32.const 8
        i32.add
        call $f10
        i32.xor
        i32.store offset=204
        local.get $l5
        local.get $l5
        i32.load offset=200
        local.get $l5
        i32.load offset=232
        i32.const 12
        i32.add
        call $f10
        i32.xor
        i32.store offset=200
        local.get $l5
        local.get $l5
        i32.load offset=196
        local.get $l5
        i32.load offset=232
        i32.const 16
        i32.add
        call $f10
        i32.xor
        i32.store offset=196
        local.get $l5
        local.get $l5
        i32.load offset=192
        local.get $l5
        i32.load offset=232
        i32.const 20
        i32.add
        call $f10
        i32.xor
        i32.store offset=192
        local.get $l5
        local.get $l5
        i32.load offset=188
        local.get $l5
        i32.load offset=232
        i32.const 24
        i32.add
        call $f10
        i32.xor
        i32.store offset=188
        local.get $l5
        local.get $l5
        i32.load offset=184
        local.get $l5
        i32.load offset=232
        i32.const 28
        i32.add
        call $f10
        i32.xor
        i32.store offset=184
        local.get $l5
        local.get $l5
        i32.load offset=180
        local.get $l5
        i32.load offset=232
        i32.const 32
        i32.add
        call $f10
        i32.xor
        i32.store offset=180
        local.get $l5
        local.get $l5
        i32.load offset=176
        local.get $l5
        i32.load offset=232
        i32.const 36
        i32.add
        call $f10
        i32.xor
        i32.store offset=176
        local.get $l5
        local.get $l5
        i32.load offset=172
        local.get $l5
        i32.load offset=232
        i32.const 40
        i32.add
        call $f10
        i32.xor
        i32.store offset=172
        local.get $l5
        local.get $l5
        i32.load offset=168
        local.get $l5
        i32.load offset=232
        i32.const 44
        i32.add
        call $f10
        i32.xor
        i32.store offset=168
        local.get $l5
        local.get $l5
        i32.load offset=164
        local.get $l5
        i32.load offset=232
        i32.const 48
        i32.add
        call $f10
        i32.xor
        i32.store offset=164
        local.get $l5
        local.get $l5
        i32.load offset=160
        local.get $l5
        i32.load offset=232
        i32.const 52
        i32.add
        call $f10
        i32.xor
        i32.store offset=160
        local.get $l5
        local.get $l5
        i32.load offset=156
        local.get $l5
        i32.load offset=232
        i32.const 56
        i32.add
        call $f10
        i32.xor
        i32.store offset=156
        local.get $l5
        local.get $l5
        i32.load offset=152
        local.get $l5
        i32.load offset=232
        i32.const 60
        i32.add
        call $f10
        i32.xor
        i32.store offset=152
        local.get $l5
        local.get $l5
        i32.load offset=100
        i32.const 1
        i32.add
        i32.store offset=100
        local.get $l5
        i32.load offset=100
        i32.eqz
        if $I7
          local.get $l5
          local.get $l5
          i32.load offset=96
          i32.const 1
          i32.add
          i32.store offset=96
        end
        local.get $l5
        i32.load offset=228
        local.get $l5
        i32.load offset=212
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 4
        i32.add
        local.get $l5
        i32.load offset=208
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 8
        i32.add
        local.get $l5
        i32.load offset=204
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 12
        i32.add
        local.get $l5
        i32.load offset=200
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 16
        i32.add
        local.get $l5
        i32.load offset=196
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 20
        i32.add
        local.get $l5
        i32.load offset=192
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 24
        i32.add
        local.get $l5
        i32.load offset=188
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 28
        i32.add
        local.get $l5
        i32.load offset=184
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 32
        i32.add
        local.get $l5
        i32.load offset=180
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 36
        i32.add
        local.get $l5
        i32.load offset=176
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 40
        i32.add
        local.get $l5
        i32.load offset=172
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 44
        i32.add
        local.get $l5
        i32.load offset=168
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 48
        i32.add
        local.get $l5
        i32.load offset=164
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 52
        i32.add
        local.get $l5
        i32.load offset=160
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 56
        i32.add
        local.get $l5
        i32.load offset=156
        call $f8
        local.get $l5
        i32.load offset=228
        i32.const 60
        i32.add
        local.get $l5
        i32.load offset=152
        call $f8
        local.get $l5
        i32.load offset=216
        local.set $p0
        local.get $l5
        i32.load offset=220
        i32.eqz
        local.get $p0
        i32.const 64
        i32.le_u
        i32.and
        if $I8
          local.get $l5
          i32.load offset=220
          i32.eqz
          local.get $l5
          i32.load offset=216
          i32.const 64
          i32.lt_u
          i32.and
          if $I9
            local.get $l5
            i32.const 0
            i32.store offset=12
            loop $L10
              local.get $l5
              i32.load offset=220
              drop
              local.get $l5
              i32.load offset=216
              local.get $l5
              i32.load offset=12
              i32.gt_u
              if $I11
                local.get $l5
                i32.load offset=84
                local.get $l5
                i32.load offset=12
                i32.add
                local.get $l5
                i32.load offset=228
                local.get $l5
                i32.load offset=12
                i32.add
                i32.load8_u
                i32.store8
                local.get $l5
                local.get $l5
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                br $L10
              end
            end
          end
          local.get $l5
          i32.load offset=236
          i32.const 48
          i32.add
          local.get $l5
          i32.load offset=100
          i32.store
          local.get $l5
          i32.load offset=236
          i32.const 52
          i32.add
          local.get $l5
          i32.load offset=96
          i32.store
        else
          local.get $l5
          i32.load offset=220
          i32.const 1
          i32.sub
          local.set $p0
          local.get $l5
          i32.load offset=216
          i32.const -64
          i32.add
          local.tee $p1
          drop
          local.get $l5
          local.get $p1
          i32.store offset=216
          local.get $l5
          local.get $p1
          i32.const -64
          i32.lt_u
          if $I12 (result i32)
            local.get $p0
            i32.const 1
            i32.add
          else
            local.get $p0
          end
          i32.store offset=220
          local.get $l5
          local.get $l5
          i32.load offset=228
          i32.const -64
          i32.sub
          i32.store offset=228
          local.get $l5
          local.get $l5
          i32.load offset=232
          i32.const -64
          i32.sub
          i32.store offset=232
          br $L1
        end
      end
    end
    local.get $l5
    i32.const 240
    i32.add
    global.set $g0)
  (func $f5 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32)
    global.get $g0
    i32.const 96
    i32.sub
    local.tee $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=88
    local.get $l5
    local.get $p1
    i32.store offset=80
    local.get $l5
    local.get $p2
    i32.store offset=84
    local.get $l5
    local.get $p3
    i32.store offset=76
    local.get $l5
    local.get $p4
    i32.store offset=72
    block $B0
      local.get $l5
      i32.load offset=80
      local.get $l5
      i32.load offset=84
      i32.or
      i32.eqz
      if $I1
        br $B0
      end
      local.get $l5
      i32.const 8
      i32.add
      local.tee $p0
      local.get $l5
      i32.load offset=72
      call $f2
      local.get $p0
      local.get $l5
      i32.load offset=76
      i32.const 0
      call $f6
      local.get $l5
      i32.load offset=88
      local.get $l5
      i32.load offset=84
      drop
      local.get $l5
      i32.load offset=80
      call $f15
      local.get $p0
      local.get $l5
      i32.load offset=88
      local.get $l5
      i32.load offset=88
      local.get $l5
      i32.load offset=80
      local.get $l5
      i32.load offset=84
      call $f4
      local.get $p0
      call $f0
    end
    local.get $l5
    i32.const 0
    i32.store offset=92
    local.get $l5
    i32.load offset=92
    local.set $p0
    local.get $l5
    i32.const 96
    i32.add
    global.set $g0
    local.get $p0
    return)
  (func $f6 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32)
    (local $l3 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    local.get $p0
    i32.store offset=12
    local.get $l3
    local.get $p1
    i32.store offset=8
    local.get $l3
    local.get $p2
    i32.store offset=4
    local.get $l3
    i32.load offset=4
    if $I0 (result i32)
      local.get $l3
      i32.load offset=4
      call $f10
    else
      i32.const 0
    end
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 48
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.load offset=8
    call $f10
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 52
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.load offset=8
    i32.const 4
    i32.add
    call $f10
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 56
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.load offset=8
    i32.const 8
    i32.add
    call $f10
    local.set $p0
    local.get $l3
    i32.load offset=12
    i32.const 60
    i32.add
    local.get $p0
    i32.store
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0)
  (func $f7 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (param $p6 i32) (param $p7 i32) (result i32)
    (local $l8 i32)
    global.get $g0
    i32.const 128
    i32.sub
    local.tee $l8
    global.set $g0
    local.get $l8
    local.get $p0
    i32.store offset=120
    local.get $l8
    local.get $p1
    i32.store offset=116
    local.get $l8
    local.get $p2
    i32.store offset=104
    local.get $l8
    local.get $p3
    i32.store offset=108
    local.get $l8
    local.get $p4
    i32.store offset=100
    local.get $l8
    local.get $p5
    i32.store offset=88
    local.get $l8
    local.get $p6
    i32.store offset=92
    local.get $l8
    local.get $p7
    i32.store offset=84
    block $B0
      local.get $l8
      i32.load offset=104
      local.get $l8
      i32.load offset=108
      i32.or
      i32.eqz
      if $I1
        br $B0
      end
      local.get $l8
      i32.load offset=92
      local.set $p3
      local.get $l8
      i32.load offset=88
      local.set $p1
      i32.const 0
      local.set $p0
      local.get $p3
      local.set $p1
      local.get $l8
      local.get $p1
      i32.store offset=4
      local.get $l8
      local.get $l8
      i32.load offset=92
      drop
      local.get $l8
      i32.load offset=88
      i32.store
      local.get $l8
      i32.const 8
      i32.add
      local.tee $p1
      local.get $l8
      i32.load
      call $f8
      local.get $p1
      i32.const 4
      i32.add
      local.get $l8
      i32.load offset=4
      call $f8
      local.get $l8
      i32.const 16
      i32.add
      local.tee $p0
      local.get $l8
      i32.load offset=84
      call $f2
      local.get $p0
      local.get $l8
      i32.load offset=100
      local.get $p1
      call $f3
      local.get $p0
      local.get $l8
      i32.load offset=116
      local.get $l8
      i32.load offset=120
      local.get $l8
      i32.load offset=104
      local.get $l8
      i32.load offset=108
      call $f4
      local.get $p0
      call $f0
    end
    local.get $l8
    i32.const 0
    i32.store offset=124
    local.get $l8
    i32.load offset=124
    local.set $p0
    local.get $l8
    i32.const 128
    i32.add
    global.set $g0
    local.get $p0
    return)
  (func $f8 (type $t0) (param $p0 i32) (param $p1 i32)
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
  (func $f9 (type $t9) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (param $p6 i32) (result i32)
    (local $l7 i32)
    global.get $g0
    i32.const 112
    i32.sub
    local.tee $l7
    global.set $g0
    local.get $l7
    local.get $p0
    i32.store offset=104
    local.get $l7
    local.get $p1
    i32.store offset=100
    local.get $l7
    local.get $p2
    i32.store offset=88
    local.get $l7
    local.get $p3
    i32.store offset=92
    local.get $l7
    local.get $p4
    i32.store offset=84
    local.get $l7
    local.get $p5
    i32.store offset=80
    local.get $l7
    local.get $p6
    i32.store offset=76
    block $B0
      local.get $l7
      i32.load offset=88
      local.get $l7
      i32.load offset=92
      i32.or
      i32.eqz
      if $I1
        br $B0
      end
      local.get $l7
      i32.const 4
      i32.add
      local.tee $p1
      local.get $l7
      i32.load offset=80
      call $f8
      local.get $l7
      i32.const 8
      i32.add
      local.tee $p0
      local.get $l7
      i32.load offset=76
      call $f2
      local.get $p0
      local.get $l7
      i32.load offset=84
      local.get $p1
      call $f6
      local.get $p0
      local.get $l7
      i32.load offset=100
      local.get $l7
      i32.load offset=104
      local.get $l7
      i32.load offset=88
      local.get $l7
      i32.load offset=92
      call $f4
      local.get $p0
      call $f0
    end
    local.get $l7
    i32.const 0
    i32.store offset=108
    local.get $l7
    i32.load offset=108
    local.set $p0
    local.get $l7
    i32.const 112
    i32.add
    global.set $g0
    local.get $p0
    return)
  (func $f10 (type $t1) (param $p0 i32) (result i32)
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
  (func $f11 (type $t6) (param $p0 i32) (param $p1 i32) (result i32)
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
  (func $f12 (type $t6) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32)
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $p0
    i32.store offset=28
    local.get $l2
    local.get $p1
    i32.store offset=24
    local.get $l2
    i32.const 115
    i32.store offset=16
    local.get $l2
    i32.const 0
    i32.store offset=20
    local.get $l2
    i32.const 384
    i32.store offset=12
    local.get $l2
    i32.const 416
    i32.store offset=8
    local.get $l2
    i32.load offset=16
    drop
    local.get $l2
    i32.load offset=20
    if $I0
      global.get $g0
      i32.const 16
      i32.sub
      local.tee $p0
      global.set $g0
      local.get $p0
      i32.const 468
      i32.load
      i32.store offset=12
      local.get $p0
      i32.load offset=12
      if $I1
        local.get $p0
        i32.load offset=12
        call_indirect $__indirect_function_table (type $t10)
      end
      unreachable
    end
    local.get $l2
    i32.load offset=28
    local.get $l2
    i32.load offset=24
    local.get $l2
    i32.load offset=16
    local.get $l2
    i32.load offset=20
    local.get $l2
    i32.load offset=12
    i32.const 0
    i32.const 0
    local.get $l2
    i32.load offset=8
    i32.const 464
    i32.load
    i32.load offset=8
    call_indirect $__indirect_function_table (type $t5)
    local.set $p0
    local.get $l2
    i32.const 32
    i32.add
    global.set $g0
    local.get $p0
    return)
  (func $entry (type $t1) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32)
    global.get $g0
    i32.const 256
    i32.sub
    local.tee $l1
    global.set $g0
    i32.const 1234567789
    local.set $l2
    block $B0
      local.get $p0
      i32.const 0
      i32.le_s
      br_if $B0
      loop $L1
        local.get $l1
        i32.const 128
        i32.add
        i32.const 256
        call $f12
        if $I2
          i32.const -1
          local.set $l2
          br $B0
        end
        local.get $l1
        local.get $l1
        i32.const 128
        i32.add
        call $f12
        i32.eqz
        if $I3
          local.get $l3
          i32.const 1
          i32.add
          local.tee $l3
          local.get $p0
          i32.eq
          br_if $B0
          br $L1
        end
      end
      i32.const -2
      local.set $l2
    end
    local.get $l1
    i32.const 256
    i32.add
    global.set $g0
    local.get $l2
    return)
  (func $__errno_location (type $t7) (result i32)
    i32.const 472
    return)
  (func $f15 (type $t0) (param $p0 i32) (param $p1 i32)
    (local $l2 i32)
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 0
      i32.store8
      local.get $p0
      local.get $p1
      i32.add
      local.tee $l2
      i32.const 1
      i32.sub
      i32.const 0
      i32.store8
      local.get $p1
      i32.const 3
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      i32.store8 offset=2
      local.get $p0
      i32.const 0
      i32.store8 offset=1
      local.get $l2
      i32.const 3
      i32.sub
      i32.const 0
      i32.store8
      local.get $l2
      i32.const 2
      i32.sub
      i32.const 0
      i32.store8
      local.get $p1
      i32.const 7
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      i32.store8 offset=3
      local.get $l2
      i32.const 4
      i32.sub
      i32.const 0
      i32.store8
      local.get $p1
      i32.const 9
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      local.get $p0
      i32.sub
      i32.const 3
      i32.and
      local.tee $l2
      i32.add
      local.tee $p0
      i32.const 0
      i32.store
      local.get $p0
      local.get $p1
      local.get $l2
      i32.sub
      i32.const -4
      i32.and
      local.tee $l2
      i32.add
      local.tee $p1
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
      local.get $l2
      i32.const 9
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      i32.store offset=8
      local.get $p0
      i32.const 0
      i32.store offset=4
      local.get $p1
      i32.const 8
      i32.sub
      i32.const 0
      i32.store
      local.get $p1
      i32.const 12
      i32.sub
      i32.const 0
      i32.store
      local.get $l2
      i32.const 25
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      i32.store offset=24
      local.get $p0
      i32.const 0
      i32.store offset=20
      local.get $p0
      i32.const 0
      i32.store offset=16
      local.get $p0
      i32.const 0
      i32.store offset=12
      local.get $p1
      i32.const 16
      i32.sub
      i32.const 0
      i32.store
      local.get $p1
      i32.const 20
      i32.sub
      i32.const 0
      i32.store
      local.get $p1
      i32.const 24
      i32.sub
      i32.const 0
      i32.store
      local.get $p1
      i32.const 28
      i32.sub
      i32.const 0
      i32.store
      local.get $l2
      local.get $p0
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee $l2
      i32.sub
      local.tee $p1
      i32.const 32
      i32.lt_u
      br_if $B0
      local.get $p0
      local.get $l2
      i32.add
      local.set $p0
      loop $L1
        local.get $p0
        i32.const 0
        i32.store offset=24
        local.get $p0
        i32.const 0
        i32.store offset=28
        local.get $p0
        i32.const 0
        i32.store offset=16
        local.get $p0
        i32.const 0
        i32.store offset=20
        local.get $p0
        i32.const 0
        i32.store offset=8
        local.get $p0
        i32.const 0
        i32.store offset=12
        local.get $p0
        i32.const 0
        i32.store
        local.get $p0
        i32.const 0
        i32.store offset=4
        local.get $p0
        i32.const 32
        i32.add
        local.set $p0
        local.get $p1
        i32.const 32
        i32.sub
        local.tee $p1
        i32.const 31
        i32.gt_u
        br_if $L1
      end
    end)
  (func $stackSave (type $t7) (result i32)
    global.get $g0
    return)
  (func $stackRestore (type $t2) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $stackAlloc (type $t1) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0
    return)
  (table $__indirect_function_table 5 5 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 4576))
  (global $g1 (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func $__errno_location))
  (export "stackSave" (func $stackSave))
  (export "stackRestore" (func $stackRestore))
  (export "stackAlloc" (func $stackAlloc))
  (elem $e0 (i32.const 1) func $f1 $f5 $f7 $f9)
  (data $d0 (i32.const 256) "Ladies and Gentlemen of the class of '99: If I could offer you only one tip for the future, sunscreen would be it.")
  (data $d1 (i32.const 384) "iin\e9U\b6+s\cdb\bd\a8u\fcs\d6\82\19\e0\03kz\0b7\00\00\00\00\00\00\00\00\1b'Uds\e9\85\d4b\cdQ\19z\9aF\c7`\09T\9e\acdt\f2\06\c4\ee\08D\f6\83\89")
  (data $d2 (i32.const 448) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\c0\01"))
