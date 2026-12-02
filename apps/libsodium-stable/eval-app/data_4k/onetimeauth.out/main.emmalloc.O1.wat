(module
  (type $t0 (func (param i32 i32 i64 i32) (result i32)))
  (type $t1 (func (param i32 i32) (result i32)))
  (type $t2 (func (param i32 i32)))
  (type $t3 (func (param i32 i32 i64)))
  (type $t4 (func (param i32) (result i32)))
  (type $t5 (func (param i32 i32 i64) (result i32)))
  (type $t6 (func (result i32)))
  (type $t7 (func (param i32)))
  (func $3 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i64) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32)
    global.get $g0
    local.tee $l4
    local.set $l5
    local.get $l4
    i32.const 128
    i32.sub
    i32.const -64
    i32.and
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=124
    local.get $l4
    local.get $p1
    i32.store offset=120
    local.get $l4
    local.get $p2
    i64.store offset=112
    local.get $l4
    local.get $p3
    i32.store offset=108
    local.get $l4
    local.get $l4
    i32.load offset=108
    call $4
    local.get $l4
    local.get $l4
    i32.load offset=120
    local.get $l4
    i64.load offset=112
    call $5
    local.get $l4
    local.get $l4
    i32.load offset=124
    call $6
    local.get $l5
    global.set $g0
    i32.const 0)
  (func $4 (type $t2) (param $p0 i32) (param $p1 i32)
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
    i32.load offset=8
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    local.get $p0
    i32.const 67108863
    i32.and
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 3
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 4
    i32.add
    local.get $p0
    i32.const 2
    i32.shr_u
    i32.const 67108611
    i32.and
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 6
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 8
    i32.add
    local.get $p0
    i32.const 4
    i32.shr_u
    i32.const 67092735
    i32.and
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 9
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 12
    i32.add
    local.get $p0
    i32.const 6
    i32.shr_u
    i32.const 66076671
    i32.and
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 12
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 16
    i32.add
    local.get $p0
    i32.const 8
    i32.shr_u
    i32.const 1048575
    i32.and
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 20
    i32.add
    i32.const 0
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 24
    i32.add
    i32.const 0
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 28
    i32.add
    i32.const 0
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 32
    i32.add
    i32.const 0
    i32.store
    local.get $l2
    i32.load offset=12
    i32.const 36
    i32.add
    i32.const 0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 16
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 40
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 20
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 44
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 24
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 48
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=8
    i32.const 28
    i32.add
    call $11
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 52
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=12
    i64.const 0
    i64.store offset=56
    local.get $l2
    i32.load offset=12
    i32.const 0
    i32.store8 offset=80
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0)
  (func $5 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i64)
    (local $l3 i32)
    global.get $g0
    i32.const 48
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    local.get $p0
    i32.store offset=44
    local.get $l3
    local.get $p1
    i32.store offset=40
    local.get $l3
    local.get $p2
    i64.store offset=32
    block $B0
      local.get $l3
      i32.load offset=44
      i64.load offset=56
      i64.const 0
      i64.ne
      if $I1
        local.get $l3
        i64.const 16
        local.get $l3
        i32.load offset=44
        i64.load offset=56
        i64.sub
        i64.store offset=16
        local.get $l3
        i64.load offset=16
        local.get $l3
        i64.load offset=32
        i64.gt_u
        if $I2
          local.get $l3
          local.get $l3
          i64.load offset=32
          i64.store offset=16
        end
        local.get $l3
        i64.const 0
        i64.store offset=24
        loop $L3
          local.get $l3
          i64.load offset=24
          local.get $l3
          i64.load offset=16
          i64.ge_u
          i32.eqz
          if $I4
            local.get $l3
            i32.load offset=44
            i64.load offset=56
            local.get $l3
            i64.load offset=24
            i64.add
            i32.wrap_i64
            local.get $l3
            i32.load offset=44
            i32.const -64
            i32.sub
            i32.add
            local.get $l3
            i32.load offset=40
            local.get $l3
            i64.load offset=24
            i32.wrap_i64
            i32.add
            i32.load8_u
            i32.store8
            local.get $l3
            local.get $l3
            i64.load offset=24
            i64.const 1
            i64.add
            i64.store offset=24
            br $L3
          end
        end
        local.get $l3
        local.get $l3
        i64.load offset=32
        local.get $l3
        i64.load offset=16
        i64.sub
        i64.store offset=32
        local.get $l3
        local.get $l3
        i32.load offset=40
        local.get $l3
        i64.load offset=16
        i32.wrap_i64
        i32.add
        i32.store offset=40
        local.get $l3
        i32.load offset=44
        local.tee $p0
        local.get $l3
        i64.load offset=16
        local.get $p0
        i64.load offset=56
        i64.add
        i64.store offset=56
        local.get $l3
        i32.load offset=44
        i64.load offset=56
        i64.const 16
        i64.lt_u
        br_if $B0
        local.get $l3
        i32.load offset=44
        local.get $l3
        i32.load offset=44
        i32.const -64
        i32.sub
        i64.const 16
        call $12
        local.get $l3
        i32.load offset=44
        i64.const 0
        i64.store offset=56
      end
      local.get $l3
      i64.load offset=32
      i64.const 16
      i64.ge_u
      if $I5
        local.get $l3
        local.get $l3
        i64.load offset=32
        i64.const -16
        i64.and
        i64.store offset=8
        local.get $l3
        i32.load offset=44
        local.get $l3
        i32.load offset=40
        local.get $l3
        i64.load offset=8
        call $12
        local.get $l3
        local.get $l3
        i32.load offset=40
        local.get $l3
        i64.load offset=8
        i32.wrap_i64
        i32.add
        i32.store offset=40
        local.get $l3
        local.get $l3
        i64.load offset=32
        local.get $l3
        i64.load offset=8
        i64.sub
        i64.store offset=32
      end
      local.get $l3
      i64.load offset=32
      i64.eqz
      br_if $B0
      local.get $l3
      i64.const 0
      i64.store offset=24
      loop $L6
        local.get $l3
        i64.load offset=24
        local.get $l3
        i64.load offset=32
        i64.ge_u
        i32.eqz
        if $I7
          local.get $l3
          i32.load offset=44
          i64.load offset=56
          local.get $l3
          i64.load offset=24
          i64.add
          i32.wrap_i64
          local.get $l3
          i32.load offset=44
          i32.const -64
          i32.sub
          i32.add
          local.get $l3
          i32.load offset=40
          local.get $l3
          i64.load offset=24
          i32.wrap_i64
          i32.add
          i32.load8_u
          i32.store8
          local.get $l3
          local.get $l3
          i64.load offset=24
          i64.const 1
          i64.add
          i64.store offset=24
          br $L6
        end
      end
      local.get $l3
      i32.load offset=44
      local.tee $p0
      local.get $l3
      i64.load offset=32
      local.get $p0
      i64.load offset=56
      i64.add
      i64.store offset=56
    end
    local.get $l3
    i32.const 48
    i32.add
    global.set $g0)
  (func $6 (type $t2) (param $p0 i32) (param $p1 i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i64)
    global.get $g0
    i32.const 80
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $p0
    i32.store offset=76
    local.get $l2
    local.get $p1
    i32.store offset=72
    local.get $l2
    i32.load offset=76
    i64.load offset=56
    i64.const 0
    i64.ne
    if $I0
      local.get $l2
      local.get $l2
      i32.load offset=76
      i64.load offset=56
      i64.store
      local.get $l2
      i32.load offset=76
      i32.const -64
      i32.sub
      local.set $p0
      local.get $l2
      local.get $l2
      i64.load
      local.tee $l5
      i64.const 1
      i64.add
      i64.store
      local.get $l5
      i32.wrap_i64
      local.get $p0
      i32.add
      i32.const 1
      i32.store8
      loop $L1
        local.get $l2
        i64.load
        i64.const 16
        i64.lt_u
        if $I2
          local.get $l2
          i64.load
          i32.wrap_i64
          local.get $l2
          i32.load offset=76
          i32.const -64
          i32.sub
          i32.add
          i32.const 0
          i32.store8
          local.get $l2
          local.get $l2
          i64.load
          i64.const 1
          i64.add
          i64.store
          br $L1
        end
      end
      local.get $l2
      i32.load offset=76
      i32.const 1
      i32.store8 offset=80
      local.get $l2
      i32.load offset=76
      local.get $l2
      i32.load offset=76
      i32.const -64
      i32.sub
      i64.const 16
      call $12
    end
    local.get $l2
    local.get $l2
    i32.load offset=76
    i32.const 20
    i32.add
    i32.load
    i32.store offset=68
    local.get $l2
    local.get $l2
    i32.load offset=76
    i32.const 24
    i32.add
    i32.load
    i32.store offset=64
    local.get $l2
    local.get $l2
    i32.load offset=76
    i32.const 28
    i32.add
    i32.load
    i32.store offset=60
    local.get $l2
    local.get $l2
    i32.load offset=76
    i32.const 32
    i32.add
    i32.load
    i32.store offset=56
    local.get $l2
    local.get $l2
    i32.load offset=76
    i32.const 36
    i32.add
    i32.load
    i32.store offset=52
    local.get $l2
    local.get $l2
    i32.load offset=64
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=64
    i32.const 67108863
    i32.and
    i32.store offset=64
    local.get $l2
    local.get $l2
    i32.load offset=48
    local.get $l2
    i32.load offset=60
    i32.add
    i32.store offset=60
    local.get $l2
    local.get $l2
    i32.load offset=60
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=60
    i32.const 67108863
    i32.and
    i32.store offset=60
    local.get $l2
    local.get $l2
    i32.load offset=48
    local.get $l2
    i32.load offset=56
    i32.add
    i32.store offset=56
    local.get $l2
    local.get $l2
    i32.load offset=56
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=56
    i32.const 67108863
    i32.and
    i32.store offset=56
    local.get $l2
    local.get $l2
    i32.load offset=48
    local.get $l2
    i32.load offset=52
    i32.add
    i32.store offset=52
    local.get $l2
    local.get $l2
    i32.load offset=52
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=52
    i32.const 67108863
    i32.and
    i32.store offset=52
    local.get $l2
    local.get $l2
    i32.load offset=68
    local.get $l2
    i32.load offset=48
    i32.const 5
    i32.mul
    i32.add
    i32.store offset=68
    local.get $l2
    local.get $l2
    i32.load offset=68
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=68
    i32.const 67108863
    i32.and
    i32.store offset=68
    local.get $l2
    local.get $l2
    i32.load offset=48
    local.get $l2
    i32.load offset=64
    i32.add
    i32.store offset=64
    local.get $l2
    local.get $l2
    i32.load offset=68
    i32.const 5
    i32.add
    i32.store offset=44
    local.get $l2
    local.get $l2
    i32.load offset=44
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=44
    i32.const 67108863
    i32.and
    i32.store offset=44
    local.get $l2
    local.get $l2
    i32.load offset=64
    local.get $l2
    i32.load offset=48
    i32.add
    i32.store offset=40
    local.get $l2
    local.get $l2
    i32.load offset=40
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=40
    i32.const 67108863
    i32.and
    i32.store offset=40
    local.get $l2
    local.get $l2
    i32.load offset=60
    local.get $l2
    i32.load offset=48
    i32.add
    i32.store offset=36
    local.get $l2
    local.get $l2
    i32.load offset=36
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=36
    i32.const 67108863
    i32.and
    i32.store offset=36
    local.get $l2
    local.get $l2
    i32.load offset=56
    local.get $l2
    i32.load offset=48
    i32.add
    i32.store offset=32
    local.get $l2
    local.get $l2
    i32.load offset=32
    i32.const 26
    i32.shr_u
    i32.store offset=48
    local.get $l2
    local.get $l2
    i32.load offset=32
    i32.const 67108863
    i32.and
    i32.store offset=32
    local.get $l2
    local.get $l2
    i32.load offset=52
    local.get $l2
    i32.load offset=48
    i32.add
    i32.const 67108864
    i32.sub
    i32.store offset=28
    local.get $l2
    local.get $l2
    i32.load offset=28
    i32.const 31
    i32.shr_u
    i32.const 1
    i32.sub
    i32.store offset=12
    local.get $l2
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=44
    i32.and
    i32.store offset=44
    local.get $l2
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=40
    i32.and
    i32.store offset=40
    local.get $l2
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=36
    i32.and
    i32.store offset=36
    local.get $l2
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=32
    i32.and
    i32.store offset=32
    local.get $l2
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=28
    i32.and
    i32.store offset=28
    local.get $l2
    local.get $l2
    i32.load offset=12
    i32.const -1
    i32.xor
    i32.store offset=12
    local.get $l2
    local.get $l2
    i32.load offset=44
    local.get $l2
    i32.load offset=68
    local.get $l2
    i32.load offset=12
    i32.and
    i32.or
    i32.store offset=68
    local.get $l2
    local.get $l2
    i32.load offset=40
    local.get $l2
    i32.load offset=64
    local.get $l2
    i32.load offset=12
    i32.and
    i32.or
    i32.store offset=64
    local.get $l2
    local.get $l2
    i32.load offset=36
    local.get $l2
    i32.load offset=60
    local.get $l2
    i32.load offset=12
    i32.and
    i32.or
    i32.store offset=60
    local.get $l2
    local.get $l2
    i32.load offset=32
    local.get $l2
    i32.load offset=56
    local.get $l2
    i32.load offset=12
    i32.and
    i32.or
    i32.store offset=56
    local.get $l2
    local.get $l2
    i32.load offset=28
    local.get $l2
    i32.load offset=52
    local.get $l2
    i32.load offset=12
    i32.and
    i32.or
    i32.store offset=52
    local.get $l2
    local.get $l2
    i32.load offset=68
    local.get $l2
    i32.load offset=64
    i32.const 26
    i32.shl
    i32.or
    i32.store offset=68
    local.get $l2
    local.get $l2
    i32.load offset=60
    i32.const 20
    i32.shl
    local.get $l2
    i32.load offset=64
    i32.const 6
    i32.shr_u
    i32.or
    i32.store offset=64
    local.get $l2
    local.get $l2
    i32.load offset=56
    i32.const 14
    i32.shl
    local.get $l2
    i32.load offset=60
    i32.const 12
    i32.shr_u
    i32.or
    i32.store offset=60
    local.get $l2
    local.get $l2
    i32.load offset=52
    i32.const 8
    i32.shl
    local.get $l2
    i32.load offset=56
    i32.const 18
    i32.shr_u
    i32.or
    i32.store offset=56
    local.get $l2
    local.get $l2
    i64.load32_u offset=68
    local.get $l2
    i32.load offset=76
    i32.const 40
    i32.add
    i64.load32_u
    i64.add
    i64.store offset=16
    local.get $l2
    local.get $l2
    i64.load offset=16
    i64.store32 offset=68
    local.get $l2
    local.get $l2
    i64.load32_u offset=64
    local.get $l2
    i32.load offset=76
    i32.const 44
    i32.add
    i64.load32_u
    i64.add
    local.get $l2
    i64.load offset=16
    i64.const 32
    i64.shr_u
    i64.add
    i64.store offset=16
    local.get $l2
    local.get $l2
    i64.load offset=16
    i64.store32 offset=64
    local.get $l2
    local.get $l2
    i64.load32_u offset=60
    local.get $l2
    i32.load offset=76
    i32.const 48
    i32.add
    i64.load32_u
    i64.add
    local.get $l2
    i64.load offset=16
    i64.const 32
    i64.shr_u
    i64.add
    i64.store offset=16
    local.get $l2
    local.get $l2
    i64.load offset=16
    i64.store32 offset=60
    local.get $l2
    local.get $l2
    i64.load32_u offset=56
    local.get $l2
    i32.load offset=76
    i32.const 52
    i32.add
    i64.load32_u
    i64.add
    local.get $l2
    i64.load offset=16
    i64.const 32
    i64.shr_u
    i64.add
    i64.store offset=16
    local.get $l2
    local.get $l2
    i64.load offset=16
    i64.store32 offset=56
    local.get $l2
    i32.load offset=72
    local.get $l2
    i32.load offset=68
    call $13
    local.get $l2
    i32.load offset=72
    i32.const 4
    i32.add
    local.get $l2
    i32.load offset=64
    call $13
    local.get $l2
    i32.load offset=72
    i32.const 8
    i32.add
    local.get $l2
    i32.load offset=60
    call $13
    local.get $l2
    i32.load offset=72
    i32.const 12
    i32.add
    local.get $l2
    i32.load offset=56
    call $13
    local.get $l2
    i32.load offset=76
    local.set $p0
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=12
    local.get $l4
    i32.const 88
    i32.store offset=8
    local.get $l4
    i32.load offset=12
    local.set $p0
    block $B3
      local.get $l4
      i32.load offset=8
      local.tee $p1
      i32.eqz
      br_if $B3
      local.get $p0
      i32.const 0
      i32.store8
      local.get $p0
      local.get $p1
      i32.add
      local.tee $l3
      i32.const 1
      i32.sub
      i32.const 0
      i32.store8
      local.get $p1
      i32.const 3
      i32.lt_u
      br_if $B3
      local.get $p0
      i32.const 0
      i32.store8 offset=2
      local.get $p0
      i32.const 0
      i32.store8 offset=1
      local.get $l3
      i32.const 3
      i32.sub
      i32.const 0
      i32.store8
      local.get $l3
      i32.const 2
      i32.sub
      i32.const 0
      i32.store8
      local.get $p1
      i32.const 7
      i32.lt_u
      br_if $B3
      local.get $p0
      i32.const 0
      i32.store8 offset=3
      local.get $l3
      i32.const 4
      i32.sub
      i32.const 0
      i32.store8
      local.get $p1
      i32.const 9
      i32.lt_u
      br_if $B3
      local.get $p0
      i32.const 0
      local.get $p0
      i32.sub
      i32.const 3
      i32.and
      local.tee $l3
      i32.add
      local.tee $p0
      i32.const 0
      i32.store
      local.get $p0
      local.get $p1
      local.get $l3
      i32.sub
      i32.const -4
      i32.and
      local.tee $l3
      i32.add
      local.tee $p1
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
      local.get $l3
      i32.const 9
      i32.lt_u
      br_if $B3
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
      local.get $l3
      i32.const 25
      i32.lt_u
      br_if $B3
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
      local.get $l3
      local.get $p0
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee $l3
      i32.sub
      local.tee $p1
      i32.const 32
      i32.lt_u
      br_if $B3
      local.get $p0
      local.get $l3
      i32.add
      local.set $p0
      loop $L4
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
        br_if $L4
      end
    end
    local.get $l4
    i32.const 16
    i32.add
    global.set $g0
    local.get $l2
    i32.const 80
    i32.add
    global.set $g0)
  (func $7 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i64) (param $p3 i32) (result i32)
    (local $l4 i32)
    global.get $g0
    i32.const 48
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=44
    local.get $l4
    local.get $p1
    i32.store offset=40
    local.get $l4
    local.get $p2
    i64.store offset=32
    local.get $l4
    local.get $p3
    i32.store offset=28
    local.get $l4
    local.get $l4
    i32.load offset=40
    local.get $l4
    i64.load offset=32
    local.get $l4
    i32.load offset=28
    call $3
    drop
    local.get $l4
    i32.load offset=44
    local.set $p0
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $p1
    global.set $g0
    local.get $p1
    local.get $p0
    i32.store offset=12
    local.get $p1
    local.get $l4
    i32.store offset=8
    local.get $p1
    i32.load offset=8
    local.set $p3
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $p0
    local.get $p1
    i32.load offset=12
    i32.store offset=28
    local.get $p0
    local.get $p3
    i32.store offset=24
    local.get $p0
    i32.const 16
    i32.store offset=20
    local.get $p0
    local.get $p0
    i32.load offset=28
    i32.store offset=16
    local.get $p0
    local.get $p0
    i32.load offset=24
    i32.store offset=12
    local.get $p0
    i32.const 0
    i32.store offset=8
    local.get $p0
    i32.const 0
    i32.store offset=4
    loop $L0
      local.get $p0
      i32.load offset=4
      local.get $p0
      i32.load offset=20
      i32.lt_s
      if $I1
        local.get $p0
        local.get $p0
        i32.load offset=8
        local.get $p0
        i32.load offset=16
        local.get $p0
        i32.load offset=4
        i32.add
        i32.load8_u
        local.get $p0
        i32.load offset=12
        local.get $p0
        i32.load offset=4
        i32.add
        i32.load8_u
        i32.xor
        i32.or
        i32.store offset=8
        local.get $p0
        local.get $p0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
        br $L0
      end
    end
    local.get $p0
    i32.load offset=8
    i32.const 1
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 1
    i32.and
    i32.const 1
    i32.sub
    local.set $p0
    local.get $p1
    i32.const 16
    i32.add
    global.set $g0
    local.get $l4
    i32.const 48
    i32.add
    global.set $g0
    local.get $p0)
  (func $8 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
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
    local.get $l2
    i32.load offset=8
    call $4
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    i32.const 0)
  (func $9 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i64) (result i32)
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
    i64.store
    local.get $l3
    i32.load offset=12
    local.get $l3
    i32.load offset=8
    local.get $l3
    i64.load
    call $5
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0
    i32.const 0)
  (func $10 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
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
    local.get $l2
    i32.load offset=8
    call $6
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    i32.const 0)
  (func $11 (type $t4) (param $p0 i32) (result i32)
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
  (func $12 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i64)
    (local $l3 i32)
    global.get $g0
    i32.const 128
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    local.get $p0
    i32.store offset=124
    local.get $l3
    local.get $p1
    i32.store offset=120
    local.get $l3
    local.get $p2
    i64.store offset=112
    local.get $l3
    i32.const 0
    i32.const 16777216
    local.get $l3
    i32.load offset=124
    i32.load8_u offset=80
    select
    i32.store offset=108
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.load
    i32.store offset=104
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 4
    i32.add
    i32.load
    i32.store offset=100
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 8
    i32.add
    i32.load
    i32.store offset=96
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 12
    i32.add
    i32.load
    i32.store offset=92
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 16
    i32.add
    i32.load
    i32.store offset=88
    local.get $l3
    local.get $l3
    i32.load offset=100
    i32.const 5
    i32.mul
    i32.store offset=84
    local.get $l3
    local.get $l3
    i32.load offset=96
    i32.const 5
    i32.mul
    i32.store offset=80
    local.get $l3
    local.get $l3
    i32.load offset=92
    i32.const 5
    i32.mul
    i32.store offset=76
    local.get $l3
    local.get $l3
    i32.load offset=88
    i32.const 5
    i32.mul
    i32.store offset=72
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 20
    i32.add
    i32.load
    i32.store offset=68
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 24
    i32.add
    i32.load
    i32.store offset=64
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 28
    i32.add
    i32.load
    i32.store offset=60
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 32
    i32.add
    i32.load
    i32.store offset=56
    local.get $l3
    local.get $l3
    i32.load offset=124
    i32.const 36
    i32.add
    i32.load
    i32.store offset=52
    loop $L0
      local.get $l3
      i64.load offset=112
      i64.const 16
      i64.ge_u
      if $I1
        local.get $l3
        local.get $l3
        i32.load offset=120
        call $11
        i32.const 67108863
        i32.and
        local.get $l3
        i32.load offset=68
        i32.add
        i32.store offset=68
        local.get $l3
        local.get $l3
        i32.load offset=120
        i32.const 3
        i32.add
        call $11
        i32.const 2
        i32.shr_u
        i32.const 67108863
        i32.and
        local.get $l3
        i32.load offset=64
        i32.add
        i32.store offset=64
        local.get $l3
        local.get $l3
        i32.load offset=120
        i32.const 6
        i32.add
        call $11
        i32.const 4
        i32.shr_u
        i32.const 67108863
        i32.and
        local.get $l3
        i32.load offset=60
        i32.add
        i32.store offset=60
        local.get $l3
        local.get $l3
        i32.load offset=120
        i32.const 9
        i32.add
        call $11
        i32.const 6
        i32.shr_u
        local.get $l3
        i32.load offset=56
        i32.add
        i32.store offset=56
        local.get $l3
        local.get $l3
        i32.load offset=120
        i32.const 12
        i32.add
        call $11
        i32.const 8
        i32.shr_u
        local.get $l3
        i32.load offset=108
        i32.or
        local.get $l3
        i32.load offset=52
        i32.add
        i32.store offset=52
        local.get $l3
        local.get $l3
        i64.load32_u offset=68
        local.get $l3
        i64.load32_u offset=104
        i64.mul
        local.get $l3
        i64.load32_u offset=64
        local.get $l3
        i64.load32_u offset=72
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=60
        local.get $l3
        i64.load32_u offset=76
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=56
        local.get $l3
        i64.load32_u offset=80
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=52
        local.get $l3
        i64.load32_u offset=84
        i64.mul
        i64.add
        i64.store offset=40
        local.get $l3
        local.get $l3
        i64.load32_u offset=68
        local.get $l3
        i64.load32_u offset=100
        i64.mul
        local.get $l3
        i64.load32_u offset=64
        local.get $l3
        i64.load32_u offset=104
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=60
        local.get $l3
        i64.load32_u offset=72
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=56
        local.get $l3
        i64.load32_u offset=76
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=52
        local.get $l3
        i64.load32_u offset=80
        i64.mul
        i64.add
        i64.store offset=32
        local.get $l3
        local.get $l3
        i64.load32_u offset=68
        local.get $l3
        i64.load32_u offset=96
        i64.mul
        local.get $l3
        i64.load32_u offset=64
        local.get $l3
        i64.load32_u offset=100
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=60
        local.get $l3
        i64.load32_u offset=104
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=56
        local.get $l3
        i64.load32_u offset=72
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=52
        local.get $l3
        i64.load32_u offset=76
        i64.mul
        i64.add
        i64.store offset=24
        local.get $l3
        local.get $l3
        i64.load32_u offset=68
        local.get $l3
        i64.load32_u offset=92
        i64.mul
        local.get $l3
        i64.load32_u offset=64
        local.get $l3
        i64.load32_u offset=96
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=60
        local.get $l3
        i64.load32_u offset=100
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=56
        local.get $l3
        i64.load32_u offset=104
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=52
        local.get $l3
        i64.load32_u offset=72
        i64.mul
        i64.add
        i64.store offset=16
        local.get $l3
        local.get $l3
        i64.load32_u offset=68
        local.get $l3
        i64.load32_u offset=88
        i64.mul
        local.get $l3
        i64.load32_u offset=64
        local.get $l3
        i64.load32_u offset=92
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=60
        local.get $l3
        i64.load32_u offset=96
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=56
        local.get $l3
        i64.load32_u offset=100
        i64.mul
        i64.add
        local.get $l3
        i64.load32_u offset=52
        local.get $l3
        i64.load32_u offset=104
        i64.mul
        i64.add
        i64.store offset=8
        local.get $l3
        local.get $l3
        i64.load offset=40
        i64.const 26
        i64.shr_u
        i64.store32 offset=4
        local.get $l3
        local.get $l3
        i64.load offset=40
        i32.wrap_i64
        i32.const 67108863
        i32.and
        i32.store offset=68
        local.get $l3
        local.get $l3
        i64.load32_u offset=4
        local.get $l3
        i64.load offset=32
        i64.add
        i64.store offset=32
        local.get $l3
        local.get $l3
        i64.load offset=32
        i64.const 26
        i64.shr_u
        i64.store32 offset=4
        local.get $l3
        local.get $l3
        i64.load offset=32
        i32.wrap_i64
        i32.const 67108863
        i32.and
        i32.store offset=64
        local.get $l3
        local.get $l3
        i64.load32_u offset=4
        local.get $l3
        i64.load offset=24
        i64.add
        i64.store offset=24
        local.get $l3
        local.get $l3
        i64.load offset=24
        i64.const 26
        i64.shr_u
        i64.store32 offset=4
        local.get $l3
        local.get $l3
        i64.load offset=24
        i32.wrap_i64
        i32.const 67108863
        i32.and
        i32.store offset=60
        local.get $l3
        local.get $l3
        i64.load32_u offset=4
        local.get $l3
        i64.load offset=16
        i64.add
        i64.store offset=16
        local.get $l3
        local.get $l3
        i64.load offset=16
        i64.const 26
        i64.shr_u
        i64.store32 offset=4
        local.get $l3
        local.get $l3
        i64.load offset=16
        i32.wrap_i64
        i32.const 67108863
        i32.and
        i32.store offset=56
        local.get $l3
        local.get $l3
        i64.load32_u offset=4
        local.get $l3
        i64.load offset=8
        i64.add
        i64.store offset=8
        local.get $l3
        local.get $l3
        i64.load offset=8
        i64.const 26
        i64.shr_u
        i64.store32 offset=4
        local.get $l3
        local.get $l3
        i64.load offset=8
        i32.wrap_i64
        i32.const 67108863
        i32.and
        i32.store offset=52
        local.get $l3
        local.get $l3
        i32.load offset=68
        local.get $l3
        i32.load offset=4
        i32.const 5
        i32.mul
        i32.add
        i32.store offset=68
        local.get $l3
        local.get $l3
        i32.load offset=68
        i32.const 26
        i32.shr_u
        i32.store offset=4
        local.get $l3
        local.get $l3
        i32.load offset=68
        i32.const 67108863
        i32.and
        i32.store offset=68
        local.get $l3
        local.get $l3
        i32.load offset=4
        local.get $l3
        i32.load offset=64
        i32.add
        i32.store offset=64
        local.get $l3
        local.get $l3
        i32.load offset=120
        i32.const 16
        i32.add
        i32.store offset=120
        local.get $l3
        local.get $l3
        i64.load offset=112
        i64.const 16
        i64.sub
        i64.store offset=112
        br $L0
      end
    end
    local.get $l3
    i32.load offset=124
    i32.const 20
    i32.add
    local.get $l3
    i32.load offset=68
    i32.store
    local.get $l3
    i32.load offset=124
    i32.const 24
    i32.add
    local.get $l3
    i32.load offset=64
    i32.store
    local.get $l3
    i32.load offset=124
    i32.const 28
    i32.add
    local.get $l3
    i32.load offset=60
    i32.store
    local.get $l3
    i32.load offset=124
    i32.const 32
    i32.add
    local.get $l3
    i32.load offset=56
    i32.store
    local.get $l3
    i32.load offset=124
    i32.const 36
    i32.add
    local.get $l3
    i32.load offset=52
    i32.store
    local.get $l3
    i32.const 128
    i32.add
    global.set $g0)
  (func $13 (type $t2) (param $p0 i32) (param $p1 i32)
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
  (func $22 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i64)
    (local $l3 i32) (local $l4 i32)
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
    i64.store
    local.get $l3
    i32.load offset=12
    local.set $p1
    local.get $l3
    i32.load offset=8
    local.set $l4
    local.get $l3
    i64.load
    local.set $p2
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $p0
    global.set $g0
    local.get $p0
    local.get $p1
    i32.store offset=12
    local.get $p0
    local.get $l4
    i32.store offset=8
    local.get $p0
    local.get $p2
    i64.store
    local.get $p0
    i32.load offset=12
    local.get $p0
    i32.load offset=8
    local.get $p0
    i64.load
    i32.const 452
    i32.load
    i32.load offset=12
    call_indirect $__indirect_function_table (type $t5)
    drop
    local.get $p0
    i32.const 16
    i32.add
    global.set $g0
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0)
  (func $24 (type $t4) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i64)
    global.get $g0
    i32.const 272
    i32.sub
    local.tee $p0
    global.set $g0
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l1
    global.set $g0
    local.get $l1
    local.get $p0
    i32.const 256
    i32.add
    local.tee $l5
    i32.store offset=28
    local.get $l1
    i32.const 256
    i32.store offset=24
    local.get $l1
    i64.const 131
    i64.store offset=16
    local.get $l1
    i32.const 400
    i32.store offset=12
    local.get $l1
    i32.load offset=28
    local.set $l3
    local.get $l1
    i32.load offset=24
    local.set $l4
    local.get $l1
    i64.load offset=16
    local.set $l7
    local.get $l1
    i32.load offset=12
    local.set $l6
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $l3
    i32.store offset=28
    local.get $l2
    local.get $l4
    i32.store offset=24
    local.get $l2
    local.get $l7
    i64.store offset=16
    local.get $l2
    local.get $l6
    i32.store offset=12
    local.get $l2
    i32.load offset=28
    local.get $l2
    i32.load offset=24
    local.get $l2
    i64.load offset=16
    local.get $l2
    i32.load offset=12
    i32.const 452
    i32.load
    i32.load
    call_indirect $__indirect_function_table (type $t0)
    drop
    local.get $l2
    i32.const 32
    i32.add
    global.set $g0
    local.get $l1
    i32.const 32
    i32.add
    global.set $g0
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    global.set $g0
    local.get $l1
    local.get $p0
    i32.store offset=12
    local.get $l1
    i32.const 400
    i32.store offset=8
    local.get $l1
    i32.load offset=12
    local.set $l3
    local.get $l1
    i32.load offset=8
    local.set $l4
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $l3
    i32.store offset=12
    local.get $l2
    local.get $l4
    i32.store offset=8
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=8
    i32.const 452
    i32.load
    i32.load offset=8
    call_indirect $__indirect_function_table (type $t1)
    drop
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    local.get $l1
    i32.const 16
    i32.add
    global.set $g0
    local.get $p0
    i32.const 256
    i64.const 100
    call $22
    local.get $p0
    i32.const 356
    i64.const 31
    call $22
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    global.set $g0
    local.get $l1
    local.get $p0
    i32.store offset=12
    local.get $l1
    local.get $l5
    i32.store offset=8
    local.get $l1
    i32.load offset=12
    local.set $l3
    local.get $l1
    i32.load offset=8
    local.set $l4
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $l3
    i32.store offset=12
    local.get $l2
    local.get $l4
    i32.store offset=8
    local.get $l2
    i32.load offset=12
    local.get $l2
    i32.load offset=8
    i32.const 452
    i32.load
    i32.load offset=16
    call_indirect $__indirect_function_table (type $t1)
    drop
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    local.get $l1
    i32.const 16
    i32.add
    global.set $g0
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l1
    global.set $g0
    local.get $l1
    local.get $l5
    i32.store offset=28
    local.get $l1
    i32.const 256
    i32.store offset=24
    local.get $l1
    i64.const 131
    i64.store offset=16
    local.get $l1
    i32.const 400
    i32.store offset=12
    local.get $l1
    i32.load offset=28
    local.set $l5
    local.get $l1
    i32.load offset=24
    local.set $l3
    local.get $l1
    i64.load offset=16
    local.set $l7
    local.get $l1
    i32.load offset=12
    local.set $l4
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $l5
    i32.store offset=28
    local.get $l2
    local.get $l3
    i32.store offset=24
    local.get $l2
    local.get $l7
    i64.store offset=16
    local.get $l2
    local.get $l4
    i32.store offset=12
    local.get $l2
    i32.load offset=28
    local.get $l2
    i32.load offset=24
    local.get $l2
    i64.load offset=16
    local.get $l2
    i32.load offset=12
    i32.const 452
    i32.load
    i32.load offset=4
    call_indirect $__indirect_function_table (type $t0)
    local.set $l5
    local.get $l2
    i32.const 32
    i32.add
    global.set $g0
    local.get $l1
    i32.const 32
    i32.add
    global.set $g0
    local.get $l5
    local.set $l1
    local.get $p0
    i32.const 272
    i32.add
    global.set $g0
    i32.const -3
    i32.const 1234567789
    local.get $l1
    select)
  (func $25 (type $t6) (result i32)
    i32.const 456)
  (func $28 (type $t6) (result i32)
    global.get $g0)
  (func $29 (type $t7) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $30 (type $t4) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0)
  (table $__indirect_function_table 6 6 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 4560))
  (export "memory" (memory 0))
  (export "entry" (func $24))
  (export "__errno_location" (func $25))
  (export "__indirect_function_table" (table 0))
  (export "stackSave" (func $28))
  (export "stackRestore" (func $29))
  (export "stackAlloc" (func $30))
  (elem $e0 (i32.const 1) func $3 $7 $8 $9 $10)
  (data $d0 (i32.const 256) "\8e\99;\9fHh\12s\c2\96P\ba2\fcv\ceH3.\a7\16M\96\a4Go\b8\c51\a1\18j\c0\df\c1|\98\dc\e8{M\a7\f0\11\ecH\c9rq\d2\c2\0f\9b\92\8f\e2'\0do\b8c\d5\178\b4\8e\ee\e3\14\a7\cc\8a\b92\16EH\e5&\ae\90\22ChQz\cf\ea\bdk\b3s+\c0\e9\da\99\83+a\ca\01\b6\deV$J\9e\88\d5\f9\b3ys\f6\22\a4=\14\a6Y\9b\1feL\b4Zt\e3U\a5")
  (data $d1 (i32.const 400) "\ee\a6\a7%\1c\1er\91m\11\c2\cb!M<%%9\12\1d\8e#Ne-e\1f\a4\c8\cf\f8\80")
  (data $d2 (i32.const 432) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\b0\01"))
