(module
  (type $t0 (func (param i32)))
  (type $t1 (func (param i32 i64 i32 i32) (result i32)))
  (type $t2 (func (param i32 i32)))
  (type $t3 (func (param i32) (result i32)))
  (type $t4 (func))
  (type $t5 (func (param i32 i32 i32)))
  (type $t6 (func (param i32 i32 i64 i32 i64 i32) (result i32)))
  (type $t7 (func (result i32)))
  (type $t8 (func (param i32 i32 i32 i64)))
  (type $t9 (func (param i32 i32 i64 i32 i32 i32) (result i32)))
  (type $t10 (func (param i32 i32) (result i32)))
  (import "wasi_snapshot_preview1" "proc_exit" (func $fimport$0 (type $t0)))
  (func $0 (type $t0) (param $p0 i32)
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
    call $21
    local.get $l1
    i32.const 16
    i32.add
    global.set $g0)
  (func $3 (type $t4)
    (local $l0 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l0
    global.set $g0
    local.get $l0
    i32.const 320
    i32.load
    i32.store offset=12
    local.get $l0
    i32.load offset=12
    if $I0
      local.get $l0
      i32.load offset=12
      call_indirect $__indirect_function_table (type $t4)
    end
    i32.const 1
    call $fimport$0
    unreachable)
  (func $4 (type $t1) (param $p0 i32) (param $p1 i64) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32)
    global.get $g0
    i32.const 96
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=88
    local.get $l4
    local.get $p1
    i64.store offset=80
    local.get $l4
    local.get $p2
    i32.store offset=76
    local.get $l4
    local.get $p3
    i32.store offset=72
    block $B0
      local.get $l4
      i64.load offset=80
      i64.eqz
      if $I1
        br $B0
      end
      local.get $l4
      i32.const 8
      i32.add
      local.tee $p0
      local.get $l4
      i32.load offset=72
      call $5
      local.get $p0
      local.get $l4
      i32.load offset=76
      i32.const 0
      call $6
      local.get $l4
      i32.load offset=88
      local.get $l4
      i64.load offset=80
      i32.wrap_i64
      call $21
      local.get $p0
      local.get $l4
      i32.load offset=88
      local.get $l4
      i32.load offset=88
      local.get $l4
      i64.load offset=80
      call $7
      local.get $p0
      call $0
    end
    local.get $l4
    i32.const 0
    i32.store offset=92
    local.get $l4
    i32.load offset=92
    local.set $p0
    local.get $l4
    i32.const 96
    i32.add
    global.set $g0
    local.get $p0)
  (func $5 (type $t2) (param $p0 i32) (param $p1 i32)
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
    call $13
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
    call $13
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
    call $13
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
    call $13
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
    call $13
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
    call $13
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
    call $13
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
    call $13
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
  (func $6 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32)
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
      call $13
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
      call $13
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
    call $13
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
    call $13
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
  (func $7 (type $t8) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i64)
    (local $l4 i32)
    global.get $g0
    i32.const 240
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=236
    local.get $l4
    local.get $p1
    i32.store offset=232
    local.get $l4
    local.get $p2
    i32.store offset=228
    local.get $l4
    local.get $p3
    i64.store offset=216
    local.get $l4
    i32.const 0
    i32.store offset=84
    local.get $l4
    i64.load offset=216
    i64.eqz
    i32.eqz
    if $I0
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.load
      i32.store offset=148
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 4
      i32.add
      i32.load
      i32.store offset=144
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 8
      i32.add
      i32.load
      i32.store offset=140
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 12
      i32.add
      i32.load
      i32.store offset=136
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 16
      i32.add
      i32.load
      i32.store offset=132
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 20
      i32.add
      i32.load
      i32.store offset=128
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 24
      i32.add
      i32.load
      i32.store offset=124
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 28
      i32.add
      i32.load
      i32.store offset=120
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 32
      i32.add
      i32.load
      i32.store offset=116
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 36
      i32.add
      i32.load
      i32.store offset=112
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 40
      i32.add
      i32.load
      i32.store offset=108
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 44
      i32.add
      i32.load
      i32.store offset=104
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 48
      i32.add
      i32.load
      i32.store offset=100
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 52
      i32.add
      i32.load
      i32.store offset=96
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 56
      i32.add
      i32.load
      i32.store offset=92
      local.get $l4
      local.get $l4
      i32.load offset=236
      i32.const 60
      i32.add
      i32.load
      i32.store offset=88
      loop $L1
        local.get $l4
        i64.load offset=216
        i64.const 64
        i64.lt_u
        if $I2
          local.get $l4
          i32.const 16
          i32.add
          local.tee $p0
          i64.const 0
          local.tee $p3
          i64.store
          local.get $p0
          i32.const 56
          i32.add
          local.get $p3
          i64.store
          local.get $p0
          i32.const 48
          i32.add
          local.get $p3
          i64.store
          local.get $p0
          i32.const 40
          i32.add
          local.get $p3
          i64.store
          local.get $p0
          i32.const 32
          i32.add
          local.get $p3
          i64.store
          local.get $p0
          i32.const 24
          i32.add
          local.get $p3
          i64.store
          local.get $p0
          i32.const 16
          i32.add
          local.get $p3
          i64.store
          local.get $p0
          i32.const 8
          i32.add
          local.get $p3
          i64.store
          local.get $l4
          i32.const 0
          i32.store offset=12
          loop $L3
            local.get $l4
            i64.load32_u offset=12
            local.get $l4
            i64.load offset=216
            i64.ge_u
            i32.eqz
            if $I4
              local.get $l4
              i32.load offset=12
              local.get $l4
              i32.const 16
              i32.add
              i32.add
              local.get $l4
              i32.load offset=232
              local.get $l4
              i32.load offset=12
              i32.add
              i32.load8_u
              i32.store8
              local.get $l4
              local.get $l4
              i32.load offset=12
              i32.const 1
              i32.add
              i32.store offset=12
              br $L3
            end
          end
          local.get $l4
          local.get $l4
          i32.const 16
          i32.add
          local.tee $p0
          i32.store offset=232
          local.get $l4
          local.get $l4
          i32.load offset=228
          i32.store offset=84
          local.get $l4
          local.get $p0
          i32.store offset=228
        end
        local.get $l4
        local.get $l4
        i32.load offset=148
        i32.store offset=212
        local.get $l4
        local.get $l4
        i32.load offset=144
        i32.store offset=208
        local.get $l4
        local.get $l4
        i32.load offset=140
        i32.store offset=204
        local.get $l4
        local.get $l4
        i32.load offset=136
        i32.store offset=200
        local.get $l4
        local.get $l4
        i32.load offset=132
        i32.store offset=196
        local.get $l4
        local.get $l4
        i32.load offset=128
        i32.store offset=192
        local.get $l4
        local.get $l4
        i32.load offset=124
        i32.store offset=188
        local.get $l4
        local.get $l4
        i32.load offset=120
        i32.store offset=184
        local.get $l4
        local.get $l4
        i32.load offset=116
        i32.store offset=180
        local.get $l4
        local.get $l4
        i32.load offset=112
        i32.store offset=176
        local.get $l4
        local.get $l4
        i32.load offset=108
        i32.store offset=172
        local.get $l4
        local.get $l4
        i32.load offset=104
        i32.store offset=168
        local.get $l4
        local.get $l4
        i32.load offset=100
        i32.store offset=164
        local.get $l4
        local.get $l4
        i32.load offset=96
        i32.store offset=160
        local.get $l4
        local.get $l4
        i32.load offset=92
        i32.store offset=156
        local.get $l4
        local.get $l4
        i32.load offset=88
        i32.store offset=152
        local.get $l4
        i32.const 20
        i32.store offset=12
        loop $L5
          local.get $l4
          i32.load offset=12
          if $I6
            local.get $l4
            local.get $l4
            i32.load offset=212
            local.get $l4
            i32.load offset=196
            i32.add
            i32.store offset=212
            local.get $l4
            local.get $l4
            i32.load offset=164
            local.get $l4
            i32.load offset=212
            i32.xor
            i32.const 16
            call $14
            i32.store offset=164
            local.get $l4
            local.get $l4
            i32.load offset=180
            local.get $l4
            i32.load offset=164
            i32.add
            i32.store offset=180
            local.get $l4
            local.get $l4
            i32.load offset=196
            local.get $l4
            i32.load offset=180
            i32.xor
            i32.const 12
            call $14
            i32.store offset=196
            local.get $l4
            local.get $l4
            i32.load offset=212
            local.get $l4
            i32.load offset=196
            i32.add
            i32.store offset=212
            local.get $l4
            local.get $l4
            i32.load offset=164
            local.get $l4
            i32.load offset=212
            i32.xor
            i32.const 8
            call $14
            i32.store offset=164
            local.get $l4
            local.get $l4
            i32.load offset=180
            local.get $l4
            i32.load offset=164
            i32.add
            i32.store offset=180
            local.get $l4
            local.get $l4
            i32.load offset=196
            local.get $l4
            i32.load offset=180
            i32.xor
            i32.const 7
            call $14
            i32.store offset=196
            local.get $l4
            local.get $l4
            i32.load offset=208
            local.get $l4
            i32.load offset=192
            i32.add
            i32.store offset=208
            local.get $l4
            local.get $l4
            i32.load offset=160
            local.get $l4
            i32.load offset=208
            i32.xor
            i32.const 16
            call $14
            i32.store offset=160
            local.get $l4
            local.get $l4
            i32.load offset=176
            local.get $l4
            i32.load offset=160
            i32.add
            i32.store offset=176
            local.get $l4
            local.get $l4
            i32.load offset=192
            local.get $l4
            i32.load offset=176
            i32.xor
            i32.const 12
            call $14
            i32.store offset=192
            local.get $l4
            local.get $l4
            i32.load offset=208
            local.get $l4
            i32.load offset=192
            i32.add
            i32.store offset=208
            local.get $l4
            local.get $l4
            i32.load offset=160
            local.get $l4
            i32.load offset=208
            i32.xor
            i32.const 8
            call $14
            i32.store offset=160
            local.get $l4
            local.get $l4
            i32.load offset=176
            local.get $l4
            i32.load offset=160
            i32.add
            i32.store offset=176
            local.get $l4
            local.get $l4
            i32.load offset=192
            local.get $l4
            i32.load offset=176
            i32.xor
            i32.const 7
            call $14
            i32.store offset=192
            local.get $l4
            local.get $l4
            i32.load offset=204
            local.get $l4
            i32.load offset=188
            i32.add
            i32.store offset=204
            local.get $l4
            local.get $l4
            i32.load offset=156
            local.get $l4
            i32.load offset=204
            i32.xor
            i32.const 16
            call $14
            i32.store offset=156
            local.get $l4
            local.get $l4
            i32.load offset=172
            local.get $l4
            i32.load offset=156
            i32.add
            i32.store offset=172
            local.get $l4
            local.get $l4
            i32.load offset=188
            local.get $l4
            i32.load offset=172
            i32.xor
            i32.const 12
            call $14
            i32.store offset=188
            local.get $l4
            local.get $l4
            i32.load offset=204
            local.get $l4
            i32.load offset=188
            i32.add
            i32.store offset=204
            local.get $l4
            local.get $l4
            i32.load offset=156
            local.get $l4
            i32.load offset=204
            i32.xor
            i32.const 8
            call $14
            i32.store offset=156
            local.get $l4
            local.get $l4
            i32.load offset=172
            local.get $l4
            i32.load offset=156
            i32.add
            i32.store offset=172
            local.get $l4
            local.get $l4
            i32.load offset=188
            local.get $l4
            i32.load offset=172
            i32.xor
            i32.const 7
            call $14
            i32.store offset=188
            local.get $l4
            local.get $l4
            i32.load offset=200
            local.get $l4
            i32.load offset=184
            i32.add
            i32.store offset=200
            local.get $l4
            local.get $l4
            i32.load offset=152
            local.get $l4
            i32.load offset=200
            i32.xor
            i32.const 16
            call $14
            i32.store offset=152
            local.get $l4
            local.get $l4
            i32.load offset=168
            local.get $l4
            i32.load offset=152
            i32.add
            i32.store offset=168
            local.get $l4
            local.get $l4
            i32.load offset=184
            local.get $l4
            i32.load offset=168
            i32.xor
            i32.const 12
            call $14
            i32.store offset=184
            local.get $l4
            local.get $l4
            i32.load offset=200
            local.get $l4
            i32.load offset=184
            i32.add
            i32.store offset=200
            local.get $l4
            local.get $l4
            i32.load offset=152
            local.get $l4
            i32.load offset=200
            i32.xor
            i32.const 8
            call $14
            i32.store offset=152
            local.get $l4
            local.get $l4
            i32.load offset=168
            local.get $l4
            i32.load offset=152
            i32.add
            i32.store offset=168
            local.get $l4
            local.get $l4
            i32.load offset=184
            local.get $l4
            i32.load offset=168
            i32.xor
            i32.const 7
            call $14
            i32.store offset=184
            local.get $l4
            local.get $l4
            i32.load offset=212
            local.get $l4
            i32.load offset=192
            i32.add
            i32.store offset=212
            local.get $l4
            local.get $l4
            i32.load offset=152
            local.get $l4
            i32.load offset=212
            i32.xor
            i32.const 16
            call $14
            i32.store offset=152
            local.get $l4
            local.get $l4
            i32.load offset=172
            local.get $l4
            i32.load offset=152
            i32.add
            i32.store offset=172
            local.get $l4
            local.get $l4
            i32.load offset=192
            local.get $l4
            i32.load offset=172
            i32.xor
            i32.const 12
            call $14
            i32.store offset=192
            local.get $l4
            local.get $l4
            i32.load offset=212
            local.get $l4
            i32.load offset=192
            i32.add
            i32.store offset=212
            local.get $l4
            local.get $l4
            i32.load offset=152
            local.get $l4
            i32.load offset=212
            i32.xor
            i32.const 8
            call $14
            i32.store offset=152
            local.get $l4
            local.get $l4
            i32.load offset=172
            local.get $l4
            i32.load offset=152
            i32.add
            i32.store offset=172
            local.get $l4
            local.get $l4
            i32.load offset=192
            local.get $l4
            i32.load offset=172
            i32.xor
            i32.const 7
            call $14
            i32.store offset=192
            local.get $l4
            local.get $l4
            i32.load offset=208
            local.get $l4
            i32.load offset=188
            i32.add
            i32.store offset=208
            local.get $l4
            local.get $l4
            i32.load offset=164
            local.get $l4
            i32.load offset=208
            i32.xor
            i32.const 16
            call $14
            i32.store offset=164
            local.get $l4
            local.get $l4
            i32.load offset=168
            local.get $l4
            i32.load offset=164
            i32.add
            i32.store offset=168
            local.get $l4
            local.get $l4
            i32.load offset=188
            local.get $l4
            i32.load offset=168
            i32.xor
            i32.const 12
            call $14
            i32.store offset=188
            local.get $l4
            local.get $l4
            i32.load offset=208
            local.get $l4
            i32.load offset=188
            i32.add
            i32.store offset=208
            local.get $l4
            local.get $l4
            i32.load offset=164
            local.get $l4
            i32.load offset=208
            i32.xor
            i32.const 8
            call $14
            i32.store offset=164
            local.get $l4
            local.get $l4
            i32.load offset=168
            local.get $l4
            i32.load offset=164
            i32.add
            i32.store offset=168
            local.get $l4
            local.get $l4
            i32.load offset=188
            local.get $l4
            i32.load offset=168
            i32.xor
            i32.const 7
            call $14
            i32.store offset=188
            local.get $l4
            local.get $l4
            i32.load offset=204
            local.get $l4
            i32.load offset=184
            i32.add
            i32.store offset=204
            local.get $l4
            local.get $l4
            i32.load offset=160
            local.get $l4
            i32.load offset=204
            i32.xor
            i32.const 16
            call $14
            i32.store offset=160
            local.get $l4
            local.get $l4
            i32.load offset=180
            local.get $l4
            i32.load offset=160
            i32.add
            i32.store offset=180
            local.get $l4
            local.get $l4
            i32.load offset=184
            local.get $l4
            i32.load offset=180
            i32.xor
            i32.const 12
            call $14
            i32.store offset=184
            local.get $l4
            local.get $l4
            i32.load offset=204
            local.get $l4
            i32.load offset=184
            i32.add
            i32.store offset=204
            local.get $l4
            local.get $l4
            i32.load offset=160
            local.get $l4
            i32.load offset=204
            i32.xor
            i32.const 8
            call $14
            i32.store offset=160
            local.get $l4
            local.get $l4
            i32.load offset=180
            local.get $l4
            i32.load offset=160
            i32.add
            i32.store offset=180
            local.get $l4
            local.get $l4
            i32.load offset=184
            local.get $l4
            i32.load offset=180
            i32.xor
            i32.const 7
            call $14
            i32.store offset=184
            local.get $l4
            local.get $l4
            i32.load offset=200
            local.get $l4
            i32.load offset=196
            i32.add
            i32.store offset=200
            local.get $l4
            local.get $l4
            i32.load offset=156
            local.get $l4
            i32.load offset=200
            i32.xor
            i32.const 16
            call $14
            i32.store offset=156
            local.get $l4
            local.get $l4
            i32.load offset=176
            local.get $l4
            i32.load offset=156
            i32.add
            i32.store offset=176
            local.get $l4
            local.get $l4
            i32.load offset=196
            local.get $l4
            i32.load offset=176
            i32.xor
            i32.const 12
            call $14
            i32.store offset=196
            local.get $l4
            local.get $l4
            i32.load offset=200
            local.get $l4
            i32.load offset=196
            i32.add
            i32.store offset=200
            local.get $l4
            local.get $l4
            i32.load offset=156
            local.get $l4
            i32.load offset=200
            i32.xor
            i32.const 8
            call $14
            i32.store offset=156
            local.get $l4
            local.get $l4
            i32.load offset=176
            local.get $l4
            i32.load offset=156
            i32.add
            i32.store offset=176
            local.get $l4
            local.get $l4
            i32.load offset=196
            local.get $l4
            i32.load offset=176
            i32.xor
            i32.const 7
            call $14
            i32.store offset=196
            local.get $l4
            local.get $l4
            i32.load offset=12
            i32.const 2
            i32.sub
            i32.store offset=12
            br $L5
          end
        end
        local.get $l4
        local.get $l4
        i32.load offset=212
        local.get $l4
        i32.load offset=148
        i32.add
        i32.store offset=212
        local.get $l4
        local.get $l4
        i32.load offset=208
        local.get $l4
        i32.load offset=144
        i32.add
        i32.store offset=208
        local.get $l4
        local.get $l4
        i32.load offset=204
        local.get $l4
        i32.load offset=140
        i32.add
        i32.store offset=204
        local.get $l4
        local.get $l4
        i32.load offset=200
        local.get $l4
        i32.load offset=136
        i32.add
        i32.store offset=200
        local.get $l4
        local.get $l4
        i32.load offset=196
        local.get $l4
        i32.load offset=132
        i32.add
        i32.store offset=196
        local.get $l4
        local.get $l4
        i32.load offset=192
        local.get $l4
        i32.load offset=128
        i32.add
        i32.store offset=192
        local.get $l4
        local.get $l4
        i32.load offset=188
        local.get $l4
        i32.load offset=124
        i32.add
        i32.store offset=188
        local.get $l4
        local.get $l4
        i32.load offset=184
        local.get $l4
        i32.load offset=120
        i32.add
        i32.store offset=184
        local.get $l4
        local.get $l4
        i32.load offset=180
        local.get $l4
        i32.load offset=116
        i32.add
        i32.store offset=180
        local.get $l4
        local.get $l4
        i32.load offset=176
        local.get $l4
        i32.load offset=112
        i32.add
        i32.store offset=176
        local.get $l4
        local.get $l4
        i32.load offset=172
        local.get $l4
        i32.load offset=108
        i32.add
        i32.store offset=172
        local.get $l4
        local.get $l4
        i32.load offset=168
        local.get $l4
        i32.load offset=104
        i32.add
        i32.store offset=168
        local.get $l4
        local.get $l4
        i32.load offset=164
        local.get $l4
        i32.load offset=100
        i32.add
        i32.store offset=164
        local.get $l4
        local.get $l4
        i32.load offset=160
        local.get $l4
        i32.load offset=96
        i32.add
        i32.store offset=160
        local.get $l4
        local.get $l4
        i32.load offset=156
        local.get $l4
        i32.load offset=92
        i32.add
        i32.store offset=156
        local.get $l4
        local.get $l4
        i32.load offset=152
        local.get $l4
        i32.load offset=88
        i32.add
        i32.store offset=152
        local.get $l4
        local.get $l4
        i32.load offset=212
        local.get $l4
        i32.load offset=232
        call $13
        i32.xor
        i32.store offset=212
        local.get $l4
        local.get $l4
        i32.load offset=208
        local.get $l4
        i32.load offset=232
        i32.const 4
        i32.add
        call $13
        i32.xor
        i32.store offset=208
        local.get $l4
        local.get $l4
        i32.load offset=204
        local.get $l4
        i32.load offset=232
        i32.const 8
        i32.add
        call $13
        i32.xor
        i32.store offset=204
        local.get $l4
        local.get $l4
        i32.load offset=200
        local.get $l4
        i32.load offset=232
        i32.const 12
        i32.add
        call $13
        i32.xor
        i32.store offset=200
        local.get $l4
        local.get $l4
        i32.load offset=196
        local.get $l4
        i32.load offset=232
        i32.const 16
        i32.add
        call $13
        i32.xor
        i32.store offset=196
        local.get $l4
        local.get $l4
        i32.load offset=192
        local.get $l4
        i32.load offset=232
        i32.const 20
        i32.add
        call $13
        i32.xor
        i32.store offset=192
        local.get $l4
        local.get $l4
        i32.load offset=188
        local.get $l4
        i32.load offset=232
        i32.const 24
        i32.add
        call $13
        i32.xor
        i32.store offset=188
        local.get $l4
        local.get $l4
        i32.load offset=184
        local.get $l4
        i32.load offset=232
        i32.const 28
        i32.add
        call $13
        i32.xor
        i32.store offset=184
        local.get $l4
        local.get $l4
        i32.load offset=180
        local.get $l4
        i32.load offset=232
        i32.const 32
        i32.add
        call $13
        i32.xor
        i32.store offset=180
        local.get $l4
        local.get $l4
        i32.load offset=176
        local.get $l4
        i32.load offset=232
        i32.const 36
        i32.add
        call $13
        i32.xor
        i32.store offset=176
        local.get $l4
        local.get $l4
        i32.load offset=172
        local.get $l4
        i32.load offset=232
        i32.const 40
        i32.add
        call $13
        i32.xor
        i32.store offset=172
        local.get $l4
        local.get $l4
        i32.load offset=168
        local.get $l4
        i32.load offset=232
        i32.const 44
        i32.add
        call $13
        i32.xor
        i32.store offset=168
        local.get $l4
        local.get $l4
        i32.load offset=164
        local.get $l4
        i32.load offset=232
        i32.const 48
        i32.add
        call $13
        i32.xor
        i32.store offset=164
        local.get $l4
        local.get $l4
        i32.load offset=160
        local.get $l4
        i32.load offset=232
        i32.const 52
        i32.add
        call $13
        i32.xor
        i32.store offset=160
        local.get $l4
        local.get $l4
        i32.load offset=156
        local.get $l4
        i32.load offset=232
        i32.const 56
        i32.add
        call $13
        i32.xor
        i32.store offset=156
        local.get $l4
        local.get $l4
        i32.load offset=152
        local.get $l4
        i32.load offset=232
        i32.const 60
        i32.add
        call $13
        i32.xor
        i32.store offset=152
        local.get $l4
        local.get $l4
        i32.load offset=100
        i32.const 1
        i32.add
        i32.store offset=100
        local.get $l4
        i32.load offset=100
        i32.eqz
        if $I7
          local.get $l4
          local.get $l4
          i32.load offset=96
          i32.const 1
          i32.add
          i32.store offset=96
        end
        local.get $l4
        i32.load offset=228
        local.get $l4
        i32.load offset=212
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 4
        i32.add
        local.get $l4
        i32.load offset=208
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 8
        i32.add
        local.get $l4
        i32.load offset=204
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 12
        i32.add
        local.get $l4
        i32.load offset=200
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 16
        i32.add
        local.get $l4
        i32.load offset=196
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 20
        i32.add
        local.get $l4
        i32.load offset=192
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 24
        i32.add
        local.get $l4
        i32.load offset=188
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 28
        i32.add
        local.get $l4
        i32.load offset=184
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 32
        i32.add
        local.get $l4
        i32.load offset=180
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 36
        i32.add
        local.get $l4
        i32.load offset=176
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 40
        i32.add
        local.get $l4
        i32.load offset=172
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 44
        i32.add
        local.get $l4
        i32.load offset=168
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 48
        i32.add
        local.get $l4
        i32.load offset=164
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 52
        i32.add
        local.get $l4
        i32.load offset=160
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 56
        i32.add
        local.get $l4
        i32.load offset=156
        call $11
        local.get $l4
        i32.load offset=228
        i32.const 60
        i32.add
        local.get $l4
        i32.load offset=152
        call $11
        local.get $l4
        i64.load offset=216
        i64.const 64
        i64.le_u
        if $I8
          local.get $l4
          i64.load offset=216
          i64.const 64
          i64.lt_u
          if $I9
            local.get $l4
            i32.const 0
            i32.store offset=12
            loop $L10
              local.get $l4
              i32.load offset=12
              local.get $l4
              i64.load offset=216
              i32.wrap_i64
              i32.ge_u
              i32.eqz
              if $I11
                local.get $l4
                i32.load offset=84
                local.get $l4
                i32.load offset=12
                i32.add
                local.get $l4
                i32.load offset=228
                local.get $l4
                i32.load offset=12
                i32.add
                i32.load8_u
                i32.store8
                local.get $l4
                local.get $l4
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                br $L10
              end
            end
          end
          local.get $l4
          i32.load offset=236
          i32.const 48
          i32.add
          local.get $l4
          i32.load offset=100
          i32.store
          local.get $l4
          i32.load offset=236
          i32.const 52
          i32.add
          local.get $l4
          i32.load offset=96
          i32.store
        else
          local.get $l4
          local.get $l4
          i64.load offset=216
          i64.const -64
          i64.add
          i64.store offset=216
          local.get $l4
          local.get $l4
          i32.load offset=228
          i32.const -64
          i32.sub
          i32.store offset=228
          local.get $l4
          local.get $l4
          i32.load offset=232
          i32.const -64
          i32.sub
          i32.store offset=232
          br $L1
        end
      end
    end
    local.get $l4
    i32.const 240
    i32.add
    global.set $g0)
  (func $8 (type $t1) (param $p0 i32) (param $p1 i64) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32)
    global.get $g0
    i32.const 96
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=88
    local.get $l4
    local.get $p1
    i64.store offset=80
    local.get $l4
    local.get $p2
    i32.store offset=76
    local.get $l4
    local.get $p3
    i32.store offset=72
    block $B0
      local.get $l4
      i64.load offset=80
      i64.eqz
      if $I1
        br $B0
      end
      local.get $l4
      i32.const 8
      i32.add
      local.tee $p0
      local.get $l4
      i32.load offset=72
      call $5
      local.get $p0
      local.get $l4
      i32.load offset=76
      i32.const 0
      call $9
      local.get $l4
      i32.load offset=88
      local.get $l4
      i64.load offset=80
      i32.wrap_i64
      call $21
      local.get $p0
      local.get $l4
      i32.load offset=88
      local.get $l4
      i32.load offset=88
      local.get $l4
      i64.load offset=80
      call $7
      local.get $p0
      call $0
    end
    local.get $l4
    i32.const 0
    i32.store offset=92
    local.get $l4
    i32.load offset=92
    local.set $p0
    local.get $l4
    i32.const 96
    i32.add
    global.set $g0
    local.get $p0)
  (func $9 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32)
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
      call $13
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
    call $13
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
    call $13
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
    call $13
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
  (func $10 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i64) (param $p3 i32) (param $p4 i64) (param $p5 i32) (result i32)
    (local $l6 i32)
    global.get $g0
    i32.const 128
    i32.sub
    local.tee $l6
    global.set $g0
    local.get $l6
    local.get $p0
    i32.store offset=120
    local.get $l6
    local.get $p1
    i32.store offset=116
    local.get $l6
    local.get $p2
    i64.store offset=104
    local.get $l6
    local.get $p3
    i32.store offset=100
    local.get $l6
    local.get $p4
    i64.store offset=88
    local.get $l6
    local.get $p5
    i32.store offset=84
    block $B0
      local.get $l6
      i64.load offset=104
      i64.eqz
      if $I1
        br $B0
      end
      local.get $l6
      local.get $l6
      i64.load offset=88
      i64.const 32
      i64.shr_u
      i64.store32 offset=4
      local.get $l6
      local.get $l6
      i64.load offset=88
      i64.store32
      local.get $l6
      i32.const 8
      i32.add
      local.tee $p1
      local.get $l6
      i32.load
      call $11
      local.get $p1
      i32.const 4
      i32.add
      local.get $l6
      i32.load offset=4
      call $11
      local.get $l6
      i32.const 16
      i32.add
      local.tee $p0
      local.get $l6
      i32.load offset=84
      call $5
      local.get $p0
      local.get $l6
      i32.load offset=100
      local.get $p1
      call $6
      local.get $p0
      local.get $l6
      i32.load offset=116
      local.get $l6
      i32.load offset=120
      local.get $l6
      i64.load offset=104
      call $7
      local.get $p0
      call $0
    end
    local.get $l6
    i32.const 0
    i32.store offset=124
    local.get $l6
    i32.load offset=124
    local.set $p0
    local.get $l6
    i32.const 128
    i32.add
    global.set $g0
    local.get $p0)
  (func $11 (type $t2) (param $p0 i32) (param $p1 i32)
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
    i32.const 8
    i32.add
    i32.load align=1
    i32.store align=1)
  (func $12 (type $t9) (param $p0 i32) (param $p1 i32) (param $p2 i64) (param $p3 i32) (param $p4 i32) (param $p5 i32) (result i32)
    (local $l6 i32)
    global.get $g0
    i32.const 112
    i32.sub
    local.tee $l6
    global.set $g0
    local.get $l6
    local.get $p0
    i32.store offset=104
    local.get $l6
    local.get $p1
    i32.store offset=100
    local.get $l6
    local.get $p2
    i64.store offset=88
    local.get $l6
    local.get $p3
    i32.store offset=84
    local.get $l6
    local.get $p4
    i32.store offset=80
    local.get $l6
    local.get $p5
    i32.store offset=76
    block $B0
      local.get $l6
      i64.load offset=88
      i64.eqz
      if $I1
        br $B0
      end
      local.get $l6
      i32.const 4
      i32.add
      local.tee $p1
      local.get $l6
      i32.load offset=80
      call $11
      local.get $l6
      i32.const 8
      i32.add
      local.tee $p0
      local.get $l6
      i32.load offset=76
      call $5
      local.get $p0
      local.get $l6
      i32.load offset=84
      local.get $p1
      call $9
      local.get $p0
      local.get $l6
      i32.load offset=100
      local.get $l6
      i32.load offset=104
      local.get $l6
      i64.load offset=88
      call $7
      local.get $p0
      call $0
    end
    local.get $l6
    i32.const 0
    i32.store offset=108
    local.get $l6
    i32.load offset=108
    local.set $p0
    local.get $l6
    i32.const 112
    i32.add
    global.set $g0
    local.get $p0)
  (func $13 (type $t3) (param $p0 i32) (result i32)
    (local $l1 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    local.get $p0
    i32.store offset=12
    local.get $l1
    i32.const 8
    i32.add
    local.get $l1
    i32.load offset=12
    i32.load align=1
    i32.store align=1
    local.get $l1
    i32.load offset=8)
  (func $14 (type $t10) (param $p0 i32) (param $p1 i32) (result i32)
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
    i32.or)
  (func $17 (type $t3) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32)
    i32.const 1234567789
    local.set $l3
    block $B0
      local.get $p0
      i32.const 0
      i32.le_s
      br_if $B0
      loop $L1
        global.get $g0
        i32.const 32
        i32.sub
        local.tee $l1
        global.set $g0
        local.get $l1
        i32.const 336
        i32.store offset=28
        local.get $l1
        i64.const 160
        i64.store offset=16
        local.get $l1
        i32.const 288
        i32.store offset=12
        local.get $l1
        i32.const 256
        i32.store offset=8
        local.get $l1
        i64.load offset=16
        i64.const 4294967295
        i64.gt_u
        if $I2
          call $3
          unreachable
        end
        local.get $l1
        i32.load offset=28
        local.get $l1
        i64.load offset=16
        local.get $l1
        i32.load offset=12
        local.get $l1
        i32.load offset=8
        i32.const 312
        i32.load
        i32.load
        call_indirect $__indirect_function_table (type $t1)
        local.set $l2
        local.get $l1
        i32.const 32
        i32.add
        global.set $g0
        local.get $l2
        if $I3
          i32.const -1
          return
        end
        global.get $g0
        i32.const 32
        i32.sub
        local.tee $l1
        global.set $g0
        local.get $l1
        i32.const 496
        i32.store offset=28
        local.get $l1
        i32.const 336
        i32.store offset=24
        local.get $l1
        i64.const 160
        i64.store offset=16
        local.get $l1
        i32.const 288
        i32.store offset=12
        local.get $l1
        i32.const 256
        i32.store offset=8
        local.get $l1
        i64.load offset=16
        i64.const 4294967295
        i64.gt_u
        if $I4
          call $3
          unreachable
        end
        local.get $l1
        i32.load offset=28
        local.get $l1
        i32.load offset=24
        local.get $l1
        i64.load offset=16
        local.get $l1
        i32.load offset=12
        i64.const 0
        local.get $l1
        i32.load offset=8
        i32.const 312
        i32.load
        i32.load offset=8
        call_indirect $__indirect_function_table (type $t6)
        local.set $l2
        local.get $l1
        i32.const 32
        i32.add
        global.set $g0
        local.get $l2
        i32.eqz
        if $I5
          local.get $l4
          i32.const 1
          i32.add
          local.tee $l4
          local.get $p0
          i32.eq
          br_if $B0
          br $L1
        end
      end
      i32.const -3
      local.set $l3
    end
    local.get $l3)
  (func $20 (type $t7) (result i32)
    i32.const 656)
  (func $21 (type $t2) (param $p0 i32) (param $p1 i32)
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
        i64.const 0
        i64.store offset=24
        local.get $p0
        i64.const 0
        i64.store offset=16
        local.get $p0
        i64.const 0
        i64.store offset=8
        local.get $p0
        i64.const 0
        i64.store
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
  (func $23 (type $t7) (result i32)
    global.get $g0)
  (func $24 (type $t0) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $25 (type $t3) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0)
  (table $__indirect_function_table 5 5 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 4768))
  (export "memory" (memory 0))
  (export "entry" (func $17))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func $20))
  (export "stackSave" (func $23))
  (export "stackRestore" (func $24))
  (export "stackAlloc" (func $25))
  (elem $e0 (i32.const 1) func $4 $8 $10 $12)
  (data $d0 (i32.const 296) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00(\01"))
