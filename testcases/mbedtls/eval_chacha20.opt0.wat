(module
  (type $t0 (func (param i32 i32 i32) (result i32)))
  (type $t1 (func (param i32 i32) (result i32)))
  (type $t2 (func (result i32)))
  (type $t3 (func (param i32)))
  (type $t4 (func (param i32) (result i32)))
  (type $t5 (func))
  (type $t6 (func (param i32 i32 i32 i32) (result i32)))
  (type $t7 (func (param i32 i32)))
  (type $t8 (func (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type $t9 (func (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type $t10 (func (param i32 i32 i32 i32)))
  (func $f0 (type $t5)
    call $emscripten_stack_init)
  (func $eval_chacha20 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i32) (local $l24 i32) (local $l25 i32) (local $l26 i32) (local $l27 i32) (local $l28 i32) (local $l29 i32) (local $l30 i32) (local $l31 i32) (local $l32 i32) (local $l33 i32) (local $l34 i32) (local $l35 i32) (local $l36 i32)
    global.get $g0
    local.set $l3
    i32.const 256
    local.set $l4
    local.get $l3
    local.get $l4
    i32.sub
    local.set $l5
    local.get $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=252
    local.get $l5
    local.get $p1
    i32.store offset=248
    local.get $l5
    local.get $p2
    i32.store offset=244
    i32.const 0
    local.set $l6
    local.get $l5
    local.get $l6
    i32.store offset=240
    i32.const 8
    local.set $l7
    local.get $l5
    local.get $l7
    i32.add
    local.set $l8
    local.get $l8
    local.set $l9
    local.get $l9
    call $f7
    i32.const 0
    local.set $l10
    local.get $l5
    local.get $l10
    i32.store offset=4
    block $B0
      loop $L1
        local.get $l5
        i32.load offset=4
        local.set $l11
        local.get $l5
        i32.load offset=252
        local.set $l12
        local.get $l11
        local.get $l12
        i32.lt_s
        local.set $l13
        i32.const 1
        local.set $l14
        local.get $l13
        local.get $l14
        i32.and
        local.set $l15
        local.get $l15
        i32.eqz
        br_if $B0
        i32.const 8
        local.set $l16
        local.get $l5
        local.get $l16
        i32.add
        local.set $l17
        local.get $l17
        local.set $l18
        i32.const 65536
        local.set $l19
        local.get $l18
        local.get $l19
        call $f8
        local.set $l20
        local.get $l5
        local.get $l20
        i32.store offset=240
        local.get $l5
        i32.load offset=248
        local.set $l21
        local.get $l5
        i32.load offset=244
        local.set $l22
        i32.const 8
        local.set $l23
        local.get $l5
        local.get $l23
        i32.add
        local.set $l24
        local.get $l24
        local.set $l25
        i32.const 32
        local.set $l26
        i32.const 65568
        local.set $l27
        i32.const 0
        local.set $l28
        i32.const 65584
        local.set $l29
        local.get $l25
        local.get $l26
        local.get $l27
        local.get $l28
        local.get $l28
        local.get $l29
        local.get $l21
        local.get $l22
        call $f11
        local.set $l30
        local.get $l5
        local.get $l30
        i32.store offset=240
        local.get $l5
        i32.load offset=4
        local.set $l31
        i32.const 1
        local.set $l32
        local.get $l31
        local.get $l32
        i32.add
        local.set $l33
        local.get $l5
        local.get $l33
        i32.store offset=4
        br $L1
      end
      unreachable
    end
    local.get $l5
    i32.load offset=240
    local.set $l34
    i32.const 256
    local.set $l35
    local.get $l5
    local.get $l35
    i32.add
    local.set $l36
    local.get $l36
    global.set $g0
    local.get $l34
    return)
  (func $f2 (type $t3) (param $p0 i32)
    local.get $p0
    i32.const 64
    call $f13
    local.get $p0
    i32.const 64
    i32.add
    i32.const 64
    call $f13
    local.get $p0
    i32.const 64
    i32.store offset=128)
  (func $f3 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    local.get $p0
    i64.const 7719281312240119090
    i64.store offset=8 align=4
    local.get $p0
    i64.const 3684054920433006693
    i64.store align=4
    local.get $p0
    local.get $p1
    i32.load align=1
    i32.store offset=16
    local.get $p0
    local.get $p1
    i32.load offset=4 align=1
    i32.store offset=20
    local.get $p0
    local.get $p1
    i32.load offset=8 align=1
    i32.store offset=24
    local.get $p0
    local.get $p1
    i32.load offset=12 align=1
    i32.store offset=28
    local.get $p0
    local.get $p1
    i32.load offset=16 align=1
    i32.store offset=32
    local.get $p0
    local.get $p1
    i32.load offset=20 align=1
    i32.store offset=36
    local.get $p0
    local.get $p1
    i32.load offset=24 align=1
    i32.store offset=40
    local.get $p0
    local.get $p1
    i32.load offset=28 align=1
    i32.store offset=44
    i32.const 0)
  (func $f4 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    local.get $p0
    local.get $p2
    i32.store offset=48
    local.get $p0
    local.get $p1
    i32.load align=1
    i32.store offset=52
    local.get $p0
    local.get $p1
    i32.load offset=4 align=1
    i32.store offset=56
    local.get $p0
    local.get $p1
    i32.load offset=8 align=1
    i32.store offset=60
    local.get $p0
    i32.const 64
    i32.add
    i32.const 64
    call $f13
    local.get $p0
    i32.const 64
    i32.store offset=128
    i32.const 0)
  (func $f5 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32)
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 64
      i32.add
      local.set $l4
      local.get $p0
      i32.load offset=128
      local.set $l5
      i32.const 0
      local.set $l6
      block $B1
        loop $L2
          local.get $l5
          i32.const 63
          i32.gt_u
          br_if $B1
          local.get $p3
          local.get $l6
          i32.add
          local.get $l4
          local.get $l5
          i32.add
          i32.load8_u
          local.get $p2
          local.get $l6
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get $p0
          local.get $p0
          i32.load offset=128
          i32.const 1
          i32.add
          local.tee $l5
          i32.store offset=128
          local.get $l6
          i32.const 1
          i32.add
          local.set $l6
          local.get $p1
          i32.const -1
          i32.add
          local.tee $p1
          br_if $L2
          br $B0
        end
        unreachable
      end
      block $B3
        local.get $p1
        i32.const 64
        i32.lt_u
        br_if $B3
        local.get $p0
        i32.const 64
        i32.add
        local.set $l7
        loop $L4
          local.get $p0
          local.get $l7
          call $f6
          local.get $p0
          local.get $p0
          i32.load offset=48
          i32.const 1
          i32.add
          i32.store offset=48
          i32.const 0
          local.set $l8
          loop $L5
            local.get $p3
            local.get $l8
            local.get $l6
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            local.get $l8
            i32.add
            local.tee $l4
            i32.load8_u
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 1
            i32.add
            local.tee $l9
            i32.add
            local.get $l4
            i32.const 1
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l9
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 2
            i32.add
            local.tee $l9
            i32.add
            local.get $l4
            i32.const 2
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l9
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 3
            i32.add
            local.tee $l9
            i32.add
            local.get $l4
            i32.const 3
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l9
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 4
            i32.add
            local.tee $l9
            i32.add
            local.get $l4
            i32.const 4
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l9
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 5
            i32.add
            local.tee $l9
            i32.add
            local.get $l4
            i32.const 5
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l9
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 6
            i32.add
            local.tee $l9
            i32.add
            local.get $l4
            i32.const 6
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l9
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l5
            i32.const 7
            i32.add
            local.tee $l5
            i32.add
            local.get $l4
            i32.const 7
            i32.add
            i32.load8_u
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $l8
            i32.const 56
            i32.lt_u
            local.set $l5
            local.get $l8
            i32.const 8
            i32.add
            local.set $l8
            local.get $l5
            br_if $L5
          end
          local.get $l6
          i32.const 64
          i32.add
          local.set $l6
          local.get $p1
          i32.const -64
          i32.add
          local.tee $p1
          i32.const 63
          i32.gt_u
          br_if $L4
        end
        local.get $p1
        i32.eqz
        br_if $B0
      end
      local.get $p0
      local.get $p0
      i32.const 64
      i32.add
      local.tee $l4
      call $f6
      local.get $p0
      local.get $p0
      i32.load offset=48
      i32.const 1
      i32.add
      i32.store offset=48
      local.get $p1
      i32.const 1
      i32.and
      local.set $l10
      i32.const 0
      local.set $l5
      block $B6
        local.get $p1
        i32.const 1
        i32.eq
        br_if $B6
        local.get $p1
        i32.const 62
        i32.and
        local.set $l11
        i32.const 0
        local.set $l5
        i32.const 0
        local.set $l8
        loop $L7
          local.get $p3
          local.get $l5
          local.get $l6
          i32.add
          local.tee $l9
          i32.add
          local.get $l4
          local.get $l5
          i32.add
          i32.load8_u
          local.get $p2
          local.get $l9
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get $p3
          local.get $l5
          i32.const 1
          i32.or
          local.tee $l9
          local.get $l6
          i32.add
          local.tee $l7
          i32.add
          local.get $l4
          local.get $l9
          i32.add
          i32.load8_u
          local.get $p2
          local.get $l7
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get $l5
          i32.const 2
          i32.add
          local.set $l5
          local.get $l8
          i32.const 2
          i32.add
          local.tee $l8
          local.get $l11
          i32.ne
          br_if $L7
        end
      end
      block $B8
        local.get $l10
        i32.eqz
        br_if $B8
        local.get $p3
        local.get $l5
        local.get $l6
        i32.add
        local.tee $l8
        i32.add
        local.get $l4
        local.get $l5
        i32.add
        i32.load8_u
        local.get $p2
        local.get $l8
        i32.add
        i32.load8_u
        i32.xor
        i32.store8
      end
      local.get $p0
      local.get $p1
      i32.store offset=128
    end
    i32.const 0)
  (func $f6 (type $t7) (param $p0 i32) (param $p1 i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i64) (local $l24 i64) (local $l25 i64) (local $l26 i64) (local $l27 i64) (local $l28 i64) (local $l29 i64) (local $l30 i64)
    global.get $g0
    i32.const 64
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    i32.const 40
    i32.add
    local.get $p0
    i32.const 40
    i32.add
    i64.load align=4
    local.tee $l23
    i64.store
    local.get $l2
    i32.const 56
    i32.add
    local.get $p0
    i32.const 56
    i32.add
    i64.load align=4
    local.tee $l24
    i64.store
    local.get $l2
    i32.const 24
    i32.add
    local.get $p0
    i32.const 24
    i32.add
    i64.load align=4
    local.tee $l25
    i64.store
    local.get $l2
    i32.const 32
    i32.add
    local.get $p0
    i32.const 32
    i32.add
    i64.load align=4
    local.tee $l26
    i64.store
    local.get $l2
    i32.const 48
    i32.add
    local.get $p0
    i32.const 48
    i32.add
    i64.load align=4
    local.tee $l27
    i64.store
    local.get $l2
    i32.const 16
    i32.add
    local.get $p0
    i32.const 16
    i32.add
    i64.load align=4
    local.tee $l28
    i64.store
    local.get $l2
    local.get $p0
    i64.load align=4
    local.tee $l29
    i64.store
    local.get $l2
    local.get $p0
    i32.const 8
    i32.add
    i64.load align=4
    local.tee $l30
    i64.store offset=8
    local.get $l23
    i32.wrap_i64
    local.set $l3
    local.get $l24
    i32.wrap_i64
    local.set $l4
    local.get $l30
    i32.wrap_i64
    local.set $l5
    local.get $l25
    i32.wrap_i64
    local.set $l6
    local.get $l26
    i32.wrap_i64
    local.set $l7
    local.get $l27
    i32.wrap_i64
    local.set $l8
    local.get $l28
    i32.wrap_i64
    local.set $l9
    local.get $l29
    i32.wrap_i64
    local.set $l10
    i32.const 0
    local.set $l11
    local.get $l2
    i32.load offset=4
    local.set $l12
    local.get $l2
    i32.load offset=44
    local.set $l13
    local.get $l2
    i32.load offset=60
    local.set $l14
    local.get $l2
    i32.load offset=12
    local.set $l15
    local.get $l2
    i32.load offset=28
    local.set $l16
    local.get $l2
    i32.load offset=36
    local.set $l17
    local.get $l2
    i32.load offset=52
    local.set $l18
    local.get $l2
    i32.load offset=20
    local.set $l19
    loop $L0
      local.get $l14
      local.get $l15
      local.get $l16
      i32.add
      local.tee $l15
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l14
      local.get $l13
      i32.add
      local.tee $l13
      local.get $l16
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l16
      local.get $l15
      i32.add
      local.tee $l20
      local.get $l8
      local.get $l10
      local.get $l9
      i32.add
      local.tee $l10
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l8
      local.get $l7
      i32.add
      local.tee $l7
      local.get $l9
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l9
      local.get $l10
      i32.add
      local.tee $l10
      local.get $l8
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l8
      local.get $l7
      i32.add
      local.tee $l7
      local.get $l9
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l9
      i32.add
      local.tee $l15
      local.get $l4
      local.get $l5
      local.get $l6
      i32.add
      local.tee $l5
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l4
      local.get $l3
      i32.add
      local.tee $l3
      local.get $l6
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l6
      local.get $l5
      i32.add
      local.tee $l5
      local.get $l4
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l21
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l4
      local.get $l18
      local.get $l12
      local.get $l19
      i32.add
      local.tee $l12
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l18
      local.get $l17
      i32.add
      local.tee $l17
      local.get $l19
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l19
      local.get $l12
      i32.add
      local.tee $l12
      local.get $l18
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l18
      local.get $l17
      i32.add
      local.tee $l22
      i32.add
      local.tee $l17
      local.get $l9
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l9
      local.get $l15
      i32.add
      local.tee $l15
      local.get $l4
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l4
      local.get $l17
      i32.add
      local.tee $l17
      local.get $l9
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l9
      local.get $l20
      local.get $l14
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l14
      local.get $l13
      i32.add
      local.tee $l13
      local.get $l16
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l16
      local.get $l5
      i32.add
      local.tee $l5
      local.get $l18
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l18
      local.get $l7
      i32.add
      local.tee $l7
      local.get $l16
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l16
      local.get $l5
      i32.add
      local.tee $l5
      local.get $l18
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l18
      local.get $l7
      i32.add
      local.tee $l7
      local.get $l16
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l16
      local.get $l21
      local.get $l3
      i32.add
      local.tee $l3
      local.get $l6
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l6
      local.get $l12
      i32.add
      local.tee $l12
      local.get $l8
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l8
      local.get $l13
      i32.add
      local.tee $l13
      local.get $l6
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l6
      local.get $l12
      i32.add
      local.tee $l12
      local.get $l8
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l8
      local.get $l13
      i32.add
      local.tee $l13
      local.get $l6
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l6
      local.get $l14
      local.get $l22
      local.get $l19
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l19
      local.get $l10
      i32.add
      local.tee $l10
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l14
      local.get $l3
      i32.add
      local.tee $l3
      local.get $l19
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l19
      local.get $l10
      i32.add
      local.tee $l10
      local.get $l14
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l14
      local.get $l3
      i32.add
      local.tee $l3
      local.get $l19
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l19
      local.get $l11
      i32.const 1
      i32.add
      local.tee $l11
      i32.const 10
      i32.ne
      br_if $L0
    end
    local.get $l2
    local.get $l10
    local.get $p0
    i32.load
    i32.add
    i32.store
    local.get $l2
    local.get $l12
    local.get $p0
    i32.load offset=4
    i32.add
    i32.store offset=4
    local.get $l2
    local.get $l5
    local.get $p0
    i32.load offset=8
    i32.add
    i32.store offset=8
    local.get $l2
    local.get $l15
    local.get $p0
    i32.load offset=12
    i32.add
    i32.store offset=12
    local.get $l2
    local.get $l9
    local.get $p0
    i32.load offset=16
    i32.add
    i32.store offset=16
    local.get $l2
    local.get $l19
    local.get $p0
    i32.load offset=20
    i32.add
    i32.store offset=20
    local.get $l2
    local.get $l6
    local.get $p0
    i32.load offset=24
    i32.add
    i32.store offset=24
    local.get $l2
    local.get $l16
    local.get $p0
    i32.load offset=28
    i32.add
    i32.store offset=28
    local.get $l2
    local.get $l7
    local.get $p0
    i32.load offset=32
    i32.add
    i32.store offset=32
    local.get $l2
    local.get $l17
    local.get $p0
    i32.load offset=36
    i32.add
    i32.store offset=36
    local.get $l2
    local.get $l3
    local.get $p0
    i32.load offset=40
    i32.add
    i32.store offset=40
    local.get $l2
    local.get $l13
    local.get $p0
    i32.load offset=44
    i32.add
    i32.store offset=44
    local.get $l2
    local.get $l8
    local.get $p0
    i32.load offset=48
    i32.add
    i32.store offset=48
    local.get $l2
    local.get $l18
    local.get $p0
    i32.load offset=52
    i32.add
    i32.store offset=52
    local.get $l2
    local.get $l4
    local.get $p0
    i32.load offset=56
    i32.add
    i32.store offset=56
    local.get $l2
    local.get $l14
    local.get $p0
    i32.load offset=60
    i32.add
    i32.store offset=60
    i32.const 0
    local.set $l16
    loop $L1
      local.get $p1
      local.get $l16
      i32.const 2
      i32.shl
      local.tee $l9
      i32.add
      local.tee $l6
      local.get $l2
      local.get $l9
      i32.add
      i32.load
      local.tee $l9
      i32.store8
      local.get $l6
      i32.const 1
      i32.add
      local.get $l9
      i32.const 8
      i32.shr_u
      i32.store8
      local.get $l6
      i32.const 2
      i32.add
      local.get $l9
      i32.const 16
      i32.shr_u
      i32.store8
      local.get $l6
      i32.const 3
      i32.add
      local.get $l9
      i32.const 24
      i32.shr_u
      i32.store8
      local.get $l16
      i32.const 1
      i32.add
      local.tee $l16
      i32.const 16
      i32.ne
      br_if $L1
    end
    local.get $l2
    i32.const 64
    call $f13
    local.get $l2
    i32.const 64
    i32.add
    global.set $g0)
  (func $f7 (type $t3) (param $p0 i32)
    local.get $p0
    call $f2
    local.get $p0
    i32.const 132
    i32.add
    call $f14
    local.get $p0
    i32.const 224
    i32.add
    i64.const 0
    i64.store
    local.get $p0
    i32.const 216
    i32.add
    i64.const 0
    i64.store
    local.get $p0
    i64.const 0
    i64.store offset=208)
  (func $f8 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    local.get $p0
    local.get $p1
    call $f3)
  (func $f9 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l4
    global.set $g0
    i32.const -84
    local.set $l5
    block $B0
      local.get $p0
      i32.load offset=224
      local.tee $l6
      i32.const -1
      i32.add
      i32.const 1
      i32.gt_u
      br_if $B0
      block $B1
        local.get $l6
        i32.const 1
        i32.ne
        br_if $B1
        local.get $p0
        i32.const 2
        i32.store offset=224
        local.get $p0
        i32.load offset=208
        i32.const 15
        i32.and
        local.tee $l5
        i32.eqz
        br_if $B1
        local.get $l4
        i64.const 0
        i64.store offset=7 align=1
        local.get $l4
        i64.const 0
        i64.store
        local.get $p0
        i32.const 132
        i32.add
        local.get $l4
        i32.const 16
        local.get $l5
        i32.sub
        call $f16
        local.tee $l5
        br_if $B0
      end
      local.get $p0
      local.get $p0
      i64.load offset=216
      local.get $p1
      i64.extend_i32_u
      i64.add
      i64.store offset=216
      block $B2
        block $B3
          local.get $p0
          i32.load offset=228
          br_if $B3
          local.get $p0
          local.get $p1
          local.get $p2
          local.get $p3
          call $f5
          local.tee $l5
          br_if $B0
          local.get $p0
          i32.const 132
          i32.add
          local.get $p3
          local.get $p1
          call $f16
          local.tee $l5
          i32.eqz
          br_if $B2
          br $B0
        end
        local.get $p0
        i32.const 132
        i32.add
        local.get $p2
        local.get $p1
        call $f16
        local.tee $l5
        br_if $B0
        local.get $p0
        local.get $p1
        local.get $p2
        local.get $p3
        call $f5
        local.tee $l5
        br_if $B0
      end
      i32.const 0
      local.set $l5
    end
    local.get $l4
    i32.const 16
    i32.add
    global.set $g0
    local.get $l5)
  (func $f10 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    global.set $g0
    i32.const -84
    local.set $l3
    block $B0
      block $B1
        block $B2
          block $B3
            local.get $p0
            i32.load offset=224
            br_table $B0 $B3 $B2 $B1
          end
          local.get $p0
          i32.load offset=208
          i32.const 15
          i32.and
          local.tee $l3
          i32.eqz
          br_if $B1
          local.get $l2
          i64.const 0
          i64.store offset=7 align=1
          local.get $l2
          i64.const 0
          i64.store
          local.get $p0
          i32.const 132
          i32.add
          local.get $l2
          i32.const 16
          local.get $l3
          i32.sub
          call $f16
          local.tee $l3
          i32.eqz
          br_if $B1
          br $B0
        end
        local.get $p0
        i32.load offset=216
        i32.const 15
        i32.and
        local.tee $l3
        i32.eqz
        br_if $B1
        local.get $l2
        i64.const 0
        i64.store offset=7 align=1
        local.get $l2
        i64.const 0
        i64.store
        local.get $p0
        i32.const 132
        i32.add
        local.get $l2
        i32.const 16
        local.get $l3
        i32.sub
        call $f16
        local.tee $l3
        br_if $B0
      end
      local.get $p0
      i32.const 3
      i32.store offset=224
      local.get $l2
      local.get $p0
      i64.load offset=208
      i64.store
      local.get $l2
      local.get $p0
      i64.load offset=216
      i64.store offset=8
      local.get $p0
      i32.const 132
      i32.add
      local.tee $p0
      local.get $l2
      i32.const 16
      call $f16
      local.tee $l3
      br_if $B0
      local.get $p0
      local.get $p1
      call $f18
      local.set $l3
    end
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    local.get $l3)
  (func $f11 (type $t8) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (param $p6 i32) (param $p7 i32) (result i32)
    local.get $p0
    i32.const 0
    local.get $p1
    local.get $p2
    local.get $p3
    local.get $p4
    local.get $p5
    local.get $p6
    local.get $p7
    call $f12)
  (func $f12 (type $t9) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (param $p6 i32) (param $p7 i32) (param $p8 i32) (result i32)
    (local $l9 i32) (local $l10 i32)
    global.get $g0
    i32.const 64
    i32.sub
    local.tee $l9
    global.set $g0
    block $B0
      block $B1
        block $B2
          local.get $p0
          local.get $p3
          i32.const 0
          call $f4
          local.tee $p3
          br_if $B2
          local.get $l9
          i32.const 56
          i32.add
          i64.const 0
          i64.store
          local.get $l9
          i32.const 48
          i32.add
          i64.const 0
          i64.store
          local.get $l9
          i32.const 40
          i32.add
          i64.const 0
          i64.store
          local.get $l9
          i32.const 32
          i32.add
          i64.const 0
          i64.store
          local.get $l9
          i32.const 24
          i32.add
          i64.const 0
          i64.store
          local.get $l9
          i32.const 16
          i32.add
          i64.const 0
          i64.store
          local.get $l9
          i64.const 0
          i64.store offset=8
          local.get $l9
          i64.const 0
          i64.store
          local.get $p0
          i32.const 64
          local.get $l9
          local.get $l9
          call $f5
          local.tee $p3
          br_if $B2
          local.get $p0
          i32.const 132
          i32.add
          local.tee $l10
          local.get $l9
          call $f15
          local.tee $p3
          i32.eqz
          br_if $B1
        end
        local.get $l9
        i32.const 64
        call $f13
        br $B0
      end
      local.get $p0
      i64.const 0
      i64.store offset=208
      local.get $p0
      local.get $p1
      i32.store offset=228
      local.get $p0
      i32.const 1
      i32.store offset=224
      local.get $p0
      i32.const 216
      i32.add
      i64.const 0
      i64.store
      local.get $l9
      i32.const 64
      call $f13
      i32.const -84
      local.set $p3
      local.get $p0
      i32.load offset=224
      i32.const 1
      i32.ne
      br_if $B0
      local.get $p0
      i32.const 208
      i32.add
      local.tee $p3
      local.get $p3
      i64.load
      local.get $p5
      i64.extend_i32_u
      i64.add
      i64.store
      local.get $l10
      local.get $p4
      local.get $p5
      call $f16
      local.tee $p3
      br_if $B0
      local.get $p0
      local.get $p2
      local.get $p6
      local.get $p7
      call $f9
      local.tee $p3
      br_if $B0
      local.get $p0
      local.get $p8
      call $f10
      local.set $p3
    end
    local.get $l9
    i32.const 64
    i32.add
    global.set $g0
    local.get $p3)
  (func $f13 (type $t7) (param $p0 i32) (param $p1 i32)
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 0
      local.get $p1
      i32.const 0
      i32.load offset=65616
      call_indirect $__indirect_function_table (type $t0)
      drop
    end)
  (func $f14 (type $t3) (param $p0 i32)
    local.get $p0
    i32.const 72
    call $f13)
  (func $f15 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    local.get $p0
    local.get $p1
    i32.load16_u align=1
    local.get $p1
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    i32.or
    local.get $p1
    i32.load8_u offset=3
    i32.const 24
    i32.shl
    i32.const 251658240
    i32.and
    i32.or
    i32.store
    local.get $p0
    local.get $p1
    i32.load offset=4 align=1
    i32.const 268435452
    i32.and
    i32.store offset=4
    local.get $p0
    local.get $p1
    i32.load offset=8 align=1
    i32.const 268435452
    i32.and
    i32.store offset=8
    local.get $p0
    local.get $p1
    i32.load offset=12 align=1
    i32.const 268435452
    i32.and
    i32.store offset=12
    local.get $p0
    local.get $p1
    i32.load offset=16 align=1
    i32.store offset=16
    local.get $p0
    local.get $p1
    i32.load offset=20 align=1
    i32.store offset=20
    local.get $p0
    local.get $p1
    i32.load offset=24 align=1
    i32.store offset=24
    local.get $p1
    i32.load offset=28 align=1
    local.set $p1
    local.get $p0
    i64.const 0
    i64.store offset=32 align=4
    local.get $p0
    local.get $p1
    i32.store offset=28
    local.get $p0
    i32.const 40
    i32.add
    i64.const 0
    i64.store align=4
    local.get $p0
    i32.const 48
    i32.add
    i32.const 0
    i32.store
    local.get $p0
    i32.const 52
    i32.add
    i32.const 16
    call $f13
    local.get $p0
    i32.const 0
    i32.store offset=68
    i32.const 0)
  (func $f16 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32)
    block $B0
      local.get $p2
      i32.eqz
      br_if $B0
      block $B1
        block $B2
          local.get $p0
          i32.load offset=68
          local.tee $l3
          br_if $B2
          i32.const 0
          local.set $l3
          br $B1
        end
        local.get $p0
        i32.const 52
        i32.add
        local.tee $l4
        local.get $l3
        i32.add
        local.set $l5
        block $B3
          local.get $p2
          i32.const 16
          local.get $l3
          i32.sub
          local.tee $l3
          i32.ge_u
          br_if $B3
          local.get $l5
          local.get $p1
          local.get $p2
          call $f19
          drop
          local.get $p0
          local.get $p0
          i32.load offset=68
          local.get $p2
          i32.add
          i32.store offset=68
          i32.const 0
          return
        end
        local.get $l5
        local.get $p1
        local.get $l3
        call $f19
        drop
        local.get $p0
        i32.const 0
        i32.store offset=68
        local.get $p0
        i32.const 1
        local.get $l4
        i32.const 1
        call $f17
        local.get $p2
        local.get $l3
        i32.sub
        local.set $p2
      end
      block $B4
        block $B5
          local.get $p2
          i32.const 16
          i32.ge_u
          br_if $B5
          local.get $p2
          local.set $l5
          br $B4
        end
        local.get $p0
        local.get $p2
        i32.const 4
        i32.shr_u
        local.get $p1
        local.get $l3
        i32.add
        i32.const 1
        call $f17
        local.get $p2
        i32.const 15
        i32.and
        local.set $l5
        local.get $l3
        local.get $p2
        i32.const -16
        i32.and
        i32.add
        local.set $l3
      end
      local.get $l5
      i32.eqz
      br_if $B0
      local.get $p0
      local.get $l5
      i32.store offset=68
      local.get $p0
      i32.const 52
      i32.add
      local.get $p1
      local.get $l3
      i32.add
      local.get $l5
      call $f19
      drop
    end
    i32.const 0)
  (func $f17 (type $t10) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i64) (local $l13 i64) (local $l14 i64) (local $l15 i64) (local $l16 i64) (local $l17 i64) (local $l18 i64) (local $l19 i64) (local $l20 i64) (local $l21 i64) (local $l22 i64) (local $l23 i64)
    local.get $p0
    i32.load offset=4
    local.tee $l4
    i32.const 2
    i32.shr_u
    local.get $l4
    i32.add
    i64.extend_i32_u
    local.set $l12
    local.get $p0
    i32.load offset=8
    local.tee $l5
    i32.const 2
    i32.shr_u
    local.get $l5
    i32.add
    i64.extend_i32_u
    local.set $l13
    local.get $p0
    i32.load offset=12
    local.tee $l6
    i32.const 2
    i32.shr_u
    local.get $l6
    i32.add
    i64.extend_i32_u
    local.set $l14
    local.get $p0
    i32.load offset=48
    local.set $l7
    local.get $p0
    i32.load offset=44
    local.set $l8
    local.get $p0
    i32.load offset=40
    local.set $l9
    local.get $p0
    i32.load offset=36
    local.set $l10
    local.get $p0
    i32.load offset=32
    local.set $l11
    local.get $l6
    i64.extend_i32_u
    local.set $l15
    local.get $l5
    i64.extend_i32_u
    local.set $l16
    local.get $l4
    i64.extend_i32_u
    local.set $l17
    local.get $p0
    i32.load
    local.tee $l6
    i64.extend_i32_u
    local.set $l18
    i32.const 0
    local.set $l5
    i32.const 0
    local.set $l4
    loop $L0
      local.get $l7
      local.get $p3
      i32.add
      local.get $p2
      local.get $l4
      i32.add
      local.tee $l7
      i64.load32_u align=1
      local.get $l11
      i64.extend_i32_u
      i64.add
      local.tee $l19
      i64.const 32
      i64.shr_u
      local.get $l10
      i64.extend_i32_u
      i64.add
      local.get $l7
      i32.const 4
      i32.add
      i64.load32_u align=1
      i64.add
      local.tee $l20
      i64.const 32
      i64.shr_u
      local.get $l9
      i64.extend_i32_u
      i64.add
      local.get $l7
      i32.const 8
      i32.add
      i64.load32_u align=1
      i64.add
      local.tee $l21
      i64.const 32
      i64.shr_u
      local.get $l8
      i64.extend_i32_u
      i64.add
      local.get $l7
      i32.const 12
      i32.add
      i64.load32_u align=1
      i64.add
      local.tee $l22
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.add
      local.tee $l7
      local.get $l6
      i32.mul
      local.get $l20
      i64.const 4294967295
      i64.and
      local.tee $l20
      local.get $l16
      i64.mul
      local.get $l19
      i64.const 4294967295
      i64.and
      local.tee $l19
      local.get $l15
      i64.mul
      i64.add
      local.get $l21
      i64.const 4294967295
      i64.and
      local.tee $l21
      local.get $l17
      i64.mul
      i64.add
      local.get $l22
      i64.const 4294967295
      i64.and
      local.tee $l22
      local.get $l18
      i64.mul
      i64.add
      local.get $l7
      i64.extend_i32_u
      local.tee $l23
      local.get $l14
      i64.mul
      i64.add
      local.get $l20
      local.get $l17
      i64.mul
      local.get $l19
      local.get $l16
      i64.mul
      i64.add
      local.get $l21
      local.get $l18
      i64.mul
      i64.add
      local.get $l22
      local.get $l14
      i64.mul
      i64.add
      local.get $l23
      local.get $l13
      i64.mul
      i64.add
      local.get $l20
      local.get $l18
      i64.mul
      local.get $l19
      local.get $l17
      i64.mul
      i64.add
      local.get $l21
      local.get $l14
      i64.mul
      i64.add
      local.get $l22
      local.get $l13
      i64.mul
      i64.add
      local.get $l20
      local.get $l14
      i64.mul
      local.get $l19
      local.get $l18
      i64.mul
      i64.add
      local.get $l21
      local.get $l13
      i64.mul
      i64.add
      local.get $l22
      local.get $l12
      i64.mul
      i64.add
      local.tee $l20
      i64.const 32
      i64.shr_u
      i64.add
      local.get $l23
      local.get $l12
      i64.mul
      i64.add
      local.tee $l19
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l21
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l22
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.add
      local.tee $l7
      i32.const 3
      i32.and
      local.get $l20
      i64.const 4294967295
      i64.and
      local.get $l7
      i32.const 2
      i32.shr_u
      i64.extend_i32_u
      i64.add
      local.get $l7
      i32.const -4
      i32.and
      i64.extend_i32_u
      i64.add
      local.tee $l20
      i64.const 32
      i64.shr_u
      local.get $l19
      i64.const 4294967295
      i64.and
      i64.add
      local.tee $l19
      i64.const 32
      i64.shr_u
      local.get $l21
      i64.const 4294967295
      i64.and
      i64.add
      local.tee $l21
      i64.const 32
      i64.shr_u
      local.get $l22
      i64.const 4294967295
      i64.and
      i64.add
      local.tee $l22
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.add
      local.set $l7
      local.get $l20
      i32.wrap_i64
      local.set $l11
      local.get $l19
      i32.wrap_i64
      local.set $l10
      local.get $l21
      i32.wrap_i64
      local.set $l9
      local.get $l22
      i32.wrap_i64
      local.set $l8
      local.get $l4
      i32.const 16
      i32.add
      local.set $l4
      local.get $l5
      i32.const 1
      i32.add
      local.tee $l5
      local.get $p1
      i32.ne
      br_if $L0
    end
    local.get $p0
    local.get $l7
    i32.store offset=48
    local.get $p0
    local.get $l8
    i32.store offset=44
    local.get $p0
    local.get $l9
    i32.store offset=40
    local.get $p0
    local.get $l10
    i32.store offset=36
    local.get $p0
    local.get $l11
    i32.store offset=32)
  (func $f18 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i64) (local $l10 i64) (local $l11 i64) (local $l12 i64) (local $l13 i64) (local $l14 i64)
    block $B0
      local.get $p0
      i32.load offset=68
      local.tee $l2
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 52
      i32.add
      local.tee $l3
      local.get $l2
      i32.add
      i32.const 1
      i32.store8
      local.get $p0
      local.get $p0
      i32.load offset=68
      local.tee $l2
      i32.const 1
      i32.add
      local.tee $l4
      i32.store offset=68
      local.get $l3
      local.get $l4
      i32.add
      i32.const 0
      i32.const 15
      local.get $l2
      i32.sub
      call $f20
      drop
      local.get $p0
      i32.const 1
      local.get $l3
      i32.const 0
      call $f17
    end
    local.get $p0
    i32.load offset=28
    local.set $l4
    local.get $p0
    i64.load32_u offset=24
    local.set $l9
    local.get $p0
    i64.load32_u offset=20
    local.set $l10
    local.get $p1
    local.get $p0
    i32.load offset=48
    local.get $p0
    i32.load offset=32
    local.tee $l2
    i64.extend_i32_u
    i64.const 5
    i64.add
    local.tee $l11
    i64.const 32
    i64.shr_u
    local.get $p0
    i32.load offset=36
    local.tee $l5
    i64.extend_i32_u
    i64.add
    local.tee $l12
    i64.const 32
    i64.shr_u
    local.get $p0
    i32.load offset=40
    local.tee $l6
    i64.extend_i32_u
    i64.add
    local.tee $l13
    i64.const 32
    i64.shr_u
    local.get $p0
    i32.load offset=44
    local.tee $l7
    i64.extend_i32_u
    i64.add
    local.tee $l14
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    i32.const 2
    i32.shr_u
    local.tee $l8
    i32.const -1
    i32.add
    local.tee $l3
    local.get $l2
    i32.and
    i32.const 0
    local.get $l8
    i32.sub
    local.tee $l2
    local.get $l11
    i32.wrap_i64
    i32.and
    i32.or
    local.tee $l8
    local.get $p0
    i32.load offset=16
    i32.add
    local.tee $p0
    i32.store8
    local.get $p1
    local.get $p0
    i32.const 24
    i32.shr_u
    i32.store8 offset=3
    local.get $p1
    local.get $p0
    i32.const 16
    i32.shr_u
    i32.store8 offset=2
    local.get $p1
    local.get $p0
    i32.const 8
    i32.shr_u
    i32.store8 offset=1
    local.get $p1
    local.get $l10
    local.get $l3
    local.get $l5
    i32.and
    local.get $l2
    local.get $l12
    i32.wrap_i64
    i32.and
    i32.or
    i64.extend_i32_u
    i64.add
    local.get $p0
    local.get $l8
    i32.lt_u
    i64.extend_i32_u
    i64.add
    local.tee $l10
    i64.store8 offset=4
    local.get $p1
    local.get $l10
    i64.const 24
    i64.shr_u
    i64.store8 offset=7
    local.get $p1
    local.get $l10
    i64.const 16
    i64.shr_u
    i64.store8 offset=6
    local.get $p1
    local.get $l10
    i64.const 8
    i64.shr_u
    i64.store8 offset=5
    local.get $p1
    local.get $l9
    local.get $l3
    local.get $l6
    i32.and
    local.get $l2
    local.get $l13
    i32.wrap_i64
    i32.and
    i32.or
    i64.extend_i32_u
    i64.add
    local.get $l10
    i64.const 32
    i64.shr_u
    i64.add
    local.tee $l10
    i64.store8 offset=8
    local.get $p1
    local.get $l10
    i64.const 24
    i64.shr_u
    i64.store8 offset=11
    local.get $p1
    local.get $l10
    i64.const 16
    i64.shr_u
    i64.store8 offset=10
    local.get $p1
    local.get $l10
    i64.const 8
    i64.shr_u
    i64.store8 offset=9
    local.get $p1
    local.get $l4
    local.get $l3
    local.get $l7
    i32.and
    local.get $l2
    local.get $l14
    i32.wrap_i64
    i32.and
    i32.or
    i32.add
    local.get $l10
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee $p0
    i32.store8 offset=12
    local.get $p1
    local.get $p0
    i32.const 24
    i32.shr_u
    i32.store8 offset=15
    local.get $p1
    local.get $p0
    i32.const 16
    i32.shr_u
    i32.store8 offset=14
    local.get $p1
    local.get $p0
    i32.const 8
    i32.shr_u
    i32.store8 offset=13
    i32.const 0)
  (func $f19 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32)
    local.get $p0
    local.get $p2
    i32.add
    local.set $l3
    block $B0
      block $B1
        block $B2
          block $B3
            local.get $p1
            local.get $p0
            i32.xor
            i32.const 3
            i32.and
            br_if $B3
            local.get $p0
            i32.const 3
            i32.and
            i32.eqz
            br_if $B2
            local.get $p2
            i32.eqz
            br_if $B2
            local.get $p0
            local.set $p2
            loop $L4
              local.get $p2
              local.get $p1
              i32.load8_u
              i32.store8
              local.get $p1
              i32.const 1
              i32.add
              local.set $p1
              local.get $p2
              i32.const 1
              i32.add
              local.tee $p2
              i32.const 3
              i32.and
              i32.eqz
              br_if $B1
              local.get $p2
              local.get $l3
              i32.lt_u
              br_if $L4
              br $B1
            end
            unreachable
          end
          block $B5
            local.get $l3
            i32.const 4
            i32.lt_u
            br_if $B5
            local.get $p0
            local.get $l3
            i32.const -4
            i32.add
            local.tee $l4
            i32.gt_u
            br_if $B5
            local.get $p0
            local.set $p2
            loop $L6
              local.get $p2
              local.get $p1
              i32.load8_u
              i32.store8
              local.get $p2
              local.get $p1
              i32.load8_u offset=1
              i32.store8 offset=1
              local.get $p2
              local.get $p1
              i32.load8_u offset=2
              i32.store8 offset=2
              local.get $p2
              local.get $p1
              i32.load8_u offset=3
              i32.store8 offset=3
              local.get $p1
              i32.const 4
              i32.add
              local.set $p1
              local.get $p2
              i32.const 4
              i32.add
              local.tee $p2
              local.get $l4
              i32.le_u
              br_if $L6
              br $B0
            end
            unreachable
          end
          local.get $p0
          local.set $p2
          br $B0
        end
        local.get $p0
        local.set $p2
      end
      local.get $l3
      i32.const -4
      i32.and
      local.set $l4
      block $B7
        local.get $l3
        i32.const 64
        i32.lt_u
        br_if $B7
        local.get $p2
        local.get $l4
        i32.const -64
        i32.add
        local.tee $l5
        i32.gt_u
        br_if $B7
        loop $L8
          local.get $p2
          local.get $p1
          i32.load
          i32.store
          local.get $p2
          local.get $p1
          i32.load offset=4
          i32.store offset=4
          local.get $p2
          local.get $p1
          i32.load offset=8
          i32.store offset=8
          local.get $p2
          local.get $p1
          i32.load offset=12
          i32.store offset=12
          local.get $p2
          local.get $p1
          i32.load offset=16
          i32.store offset=16
          local.get $p2
          local.get $p1
          i32.load offset=20
          i32.store offset=20
          local.get $p2
          local.get $p1
          i32.load offset=24
          i32.store offset=24
          local.get $p2
          local.get $p1
          i32.load offset=28
          i32.store offset=28
          local.get $p2
          local.get $p1
          i32.load offset=32
          i32.store offset=32
          local.get $p2
          local.get $p1
          i32.load offset=36
          i32.store offset=36
          local.get $p2
          local.get $p1
          i32.load offset=40
          i32.store offset=40
          local.get $p2
          local.get $p1
          i32.load offset=44
          i32.store offset=44
          local.get $p2
          local.get $p1
          i32.load offset=48
          i32.store offset=48
          local.get $p2
          local.get $p1
          i32.load offset=52
          i32.store offset=52
          local.get $p2
          local.get $p1
          i32.load offset=56
          i32.store offset=56
          local.get $p2
          local.get $p1
          i32.load offset=60
          i32.store offset=60
          local.get $p1
          i32.const 64
          i32.add
          local.set $p1
          local.get $p2
          i32.const 64
          i32.add
          local.tee $p2
          local.get $l5
          i32.le_u
          br_if $L8
        end
      end
      local.get $p2
      local.get $l4
      i32.ge_u
      br_if $B0
      loop $L9
        local.get $p2
        local.get $p1
        i32.load
        i32.store
        local.get $p1
        i32.const 4
        i32.add
        local.set $p1
        local.get $p2
        i32.const 4
        i32.add
        local.tee $p2
        local.get $l4
        i32.lt_u
        br_if $L9
      end
    end
    block $B10
      local.get $p2
      local.get $l3
      i32.ge_u
      br_if $B10
      loop $L11
        local.get $p2
        local.get $p1
        i32.load8_u
        i32.store8
        local.get $p1
        i32.const 1
        i32.add
        local.set $p1
        local.get $p2
        i32.const 1
        i32.add
        local.tee $p2
        local.get $l3
        i32.ne
        br_if $L11
      end
    end
    local.get $p0)
  (func $f20 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i64)
    block $B0
      local.get $p2
      i32.eqz
      br_if $B0
      local.get $p0
      local.get $p1
      i32.store8
      local.get $p0
      local.get $p2
      i32.add
      local.tee $l3
      i32.const -1
      i32.add
      local.get $p1
      i32.store8
      local.get $p2
      i32.const 3
      i32.lt_u
      br_if $B0
      local.get $p0
      local.get $p1
      i32.store8 offset=2
      local.get $p0
      local.get $p1
      i32.store8 offset=1
      local.get $l3
      i32.const -3
      i32.add
      local.get $p1
      i32.store8
      local.get $l3
      i32.const -2
      i32.add
      local.get $p1
      i32.store8
      local.get $p2
      i32.const 7
      i32.lt_u
      br_if $B0
      local.get $p0
      local.get $p1
      i32.store8 offset=3
      local.get $l3
      i32.const -4
      i32.add
      local.get $p1
      i32.store8
      local.get $p2
      i32.const 9
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      local.get $p0
      i32.sub
      i32.const 3
      i32.and
      local.tee $l4
      i32.add
      local.tee $l3
      local.get $p1
      i32.const 255
      i32.and
      i32.const 16843009
      i32.mul
      local.tee $p1
      i32.store
      local.get $l3
      local.get $p2
      local.get $l4
      i32.sub
      i32.const -4
      i32.and
      local.tee $l4
      i32.add
      local.tee $p2
      i32.const -4
      i32.add
      local.get $p1
      i32.store
      local.get $l4
      i32.const 9
      i32.lt_u
      br_if $B0
      local.get $l3
      local.get $p1
      i32.store offset=8
      local.get $l3
      local.get $p1
      i32.store offset=4
      local.get $p2
      i32.const -8
      i32.add
      local.get $p1
      i32.store
      local.get $p2
      i32.const -12
      i32.add
      local.get $p1
      i32.store
      local.get $l4
      i32.const 25
      i32.lt_u
      br_if $B0
      local.get $l3
      local.get $p1
      i32.store offset=24
      local.get $l3
      local.get $p1
      i32.store offset=20
      local.get $l3
      local.get $p1
      i32.store offset=16
      local.get $l3
      local.get $p1
      i32.store offset=12
      local.get $p2
      i32.const -16
      i32.add
      local.get $p1
      i32.store
      local.get $p2
      i32.const -20
      i32.add
      local.get $p1
      i32.store
      local.get $p2
      i32.const -24
      i32.add
      local.get $p1
      i32.store
      local.get $p2
      i32.const -28
      i32.add
      local.get $p1
      i32.store
      local.get $l4
      local.get $l3
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee $l5
      i32.sub
      local.tee $p2
      i32.const 32
      i32.lt_u
      br_if $B0
      local.get $p1
      i64.extend_i32_u
      i64.const 4294967297
      i64.mul
      local.set $l6
      local.get $l3
      local.get $l5
      i32.add
      local.set $p1
      loop $L1
        local.get $p1
        local.get $l6
        i64.store offset=24
        local.get $p1
        local.get $l6
        i64.store offset=16
        local.get $p1
        local.get $l6
        i64.store offset=8
        local.get $p1
        local.get $l6
        i64.store
        local.get $p1
        i32.const 32
        i32.add
        local.set $p1
        local.get $p2
        i32.const -32
        i32.add
        local.tee $p2
        i32.const 31
        i32.gt_u
        br_if $L1
      end
    end
    local.get $p0)
  (func $f21 (type $t2) (result i32)
    i32.const 67848)
  (func $f22 (type $t4) (param $p0 i32) (result i32)
    i32.const 0)
  (func $f23 (type $t2) (result i32)
    memory.size
    i32.const 16
    i32.shl)
  (func $malloc (type $t4) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    global.set $g0
    block $B0
      block $B1
        block $B2
          block $B3
            block $B4
              block $B5
                block $B6
                  block $B7
                    block $B8
                      block $B9
                        block $B10
                          local.get $p0
                          i32.const 244
                          i32.gt_u
                          br_if $B10
                          block $B11
                            i32.const 0
                            i32.load offset=67852
                            local.tee $l2
                            i32.const 16
                            local.get $p0
                            i32.const 11
                            i32.add
                            i32.const 504
                            i32.and
                            local.get $p0
                            i32.const 11
                            i32.lt_u
                            select
                            local.tee $l3
                            i32.const 3
                            i32.shr_u
                            local.tee $l4
                            i32.shr_u
                            local.tee $p0
                            i32.const 3
                            i32.and
                            i32.eqz
                            br_if $B11
                            block $B12
                              block $B13
                                local.get $p0
                                i32.const -1
                                i32.xor
                                i32.const 1
                                i32.and
                                local.get $l4
                                i32.add
                                local.tee $l3
                                i32.const 3
                                i32.shl
                                local.tee $l4
                                i32.const 67892
                                i32.add
                                local.tee $p0
                                local.get $l4
                                i32.const 67900
                                i32.add
                                i32.load
                                local.tee $l4
                                i32.load offset=8
                                local.tee $l5
                                i32.ne
                                br_if $B13
                                i32.const 0
                                local.get $l2
                                i32.const -2
                                local.get $l3
                                i32.rotl
                                i32.and
                                i32.store offset=67852
                                br $B12
                              end
                              local.get $l5
                              local.get $p0
                              i32.store offset=12
                              local.get $p0
                              local.get $l5
                              i32.store offset=8
                            end
                            local.get $l4
                            i32.const 8
                            i32.add
                            local.set $p0
                            local.get $l4
                            local.get $l3
                            i32.const 3
                            i32.shl
                            local.tee $l3
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get $l4
                            local.get $l3
                            i32.add
                            local.tee $l4
                            local.get $l4
                            i32.load offset=4
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            br $B0
                          end
                          local.get $l3
                          i32.const 0
                          i32.load offset=67860
                          local.tee $l6
                          i32.le_u
                          br_if $B9
                          block $B14
                            local.get $p0
                            i32.eqz
                            br_if $B14
                            block $B15
                              block $B16
                                local.get $p0
                                local.get $l4
                                i32.shl
                                i32.const 2
                                local.get $l4
                                i32.shl
                                local.tee $p0
                                i32.const 0
                                local.get $p0
                                i32.sub
                                i32.or
                                i32.and
                                i32.ctz
                                local.tee $l4
                                i32.const 3
                                i32.shl
                                local.tee $p0
                                i32.const 67892
                                i32.add
                                local.tee $l5
                                local.get $p0
                                i32.const 67900
                                i32.add
                                i32.load
                                local.tee $p0
                                i32.load offset=8
                                local.tee $l7
                                i32.ne
                                br_if $B16
                                i32.const 0
                                local.get $l2
                                i32.const -2
                                local.get $l4
                                i32.rotl
                                i32.and
                                local.tee $l2
                                i32.store offset=67852
                                br $B15
                              end
                              local.get $l7
                              local.get $l5
                              i32.store offset=12
                              local.get $l5
                              local.get $l7
                              i32.store offset=8
                            end
                            local.get $p0
                            local.get $l3
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get $p0
                            local.get $l3
                            i32.add
                            local.tee $l7
                            local.get $l4
                            i32.const 3
                            i32.shl
                            local.tee $l4
                            local.get $l3
                            i32.sub
                            local.tee $l3
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get $p0
                            local.get $l4
                            i32.add
                            local.get $l3
                            i32.store
                            block $B17
                              local.get $l6
                              i32.eqz
                              br_if $B17
                              local.get $l6
                              i32.const -8
                              i32.and
                              i32.const 67892
                              i32.add
                              local.set $l5
                              i32.const 0
                              i32.load offset=67872
                              local.set $l4
                              block $B18
                                block $B19
                                  local.get $l2
                                  i32.const 1
                                  local.get $l6
                                  i32.const 3
                                  i32.shr_u
                                  i32.shl
                                  local.tee $l8
                                  i32.and
                                  br_if $B19
                                  i32.const 0
                                  local.get $l2
                                  local.get $l8
                                  i32.or
                                  i32.store offset=67852
                                  local.get $l5
                                  local.set $l8
                                  br $B18
                                end
                                local.get $l5
                                i32.load offset=8
                                local.set $l8
                              end
                              local.get $l5
                              local.get $l4
                              i32.store offset=8
                              local.get $l8
                              local.get $l4
                              i32.store offset=12
                              local.get $l4
                              local.get $l5
                              i32.store offset=12
                              local.get $l4
                              local.get $l8
                              i32.store offset=8
                            end
                            local.get $p0
                            i32.const 8
                            i32.add
                            local.set $p0
                            i32.const 0
                            local.get $l7
                            i32.store offset=67872
                            i32.const 0
                            local.get $l3
                            i32.store offset=67860
                            br $B0
                          end
                          i32.const 0
                          i32.load offset=67856
                          local.tee $l9
                          i32.eqz
                          br_if $B9
                          local.get $l9
                          i32.ctz
                          i32.const 2
                          i32.shl
                          i32.const 68156
                          i32.add
                          i32.load
                          local.tee $l7
                          i32.load offset=4
                          i32.const -8
                          i32.and
                          local.get $l3
                          i32.sub
                          local.set $l4
                          local.get $l7
                          local.set $l5
                          block $B20
                            loop $L21
                              block $B22
                                local.get $l5
                                i32.load offset=16
                                local.tee $p0
                                br_if $B22
                                local.get $l5
                                i32.load offset=20
                                local.tee $p0
                                i32.eqz
                                br_if $B20
                              end
                              local.get $p0
                              i32.load offset=4
                              i32.const -8
                              i32.and
                              local.get $l3
                              i32.sub
                              local.tee $l5
                              local.get $l4
                              local.get $l5
                              local.get $l4
                              i32.lt_u
                              local.tee $l5
                              select
                              local.set $l4
                              local.get $p0
                              local.get $l7
                              local.get $l5
                              select
                              local.set $l7
                              local.get $p0
                              local.set $l5
                              br $L21
                            end
                            unreachable
                          end
                          local.get $l7
                          i32.load offset=24
                          local.set $l10
                          block $B23
                            local.get $l7
                            i32.load offset=12
                            local.tee $p0
                            local.get $l7
                            i32.eq
                            br_if $B23
                            local.get $l7
                            i32.load offset=8
                            local.tee $l5
                            local.get $p0
                            i32.store offset=12
                            local.get $p0
                            local.get $l5
                            i32.store offset=8
                            br $B1
                          end
                          block $B24
                            block $B25
                              local.get $l7
                              i32.load offset=20
                              local.tee $l5
                              i32.eqz
                              br_if $B25
                              local.get $l7
                              i32.const 20
                              i32.add
                              local.set $l8
                              br $B24
                            end
                            local.get $l7
                            i32.load offset=16
                            local.tee $l5
                            i32.eqz
                            br_if $B8
                            local.get $l7
                            i32.const 16
                            i32.add
                            local.set $l8
                          end
                          loop $L26
                            local.get $l8
                            local.set $l11
                            local.get $l5
                            local.tee $p0
                            i32.const 20
                            i32.add
                            local.set $l8
                            local.get $p0
                            i32.load offset=20
                            local.tee $l5
                            br_if $L26
                            local.get $p0
                            i32.const 16
                            i32.add
                            local.set $l8
                            local.get $p0
                            i32.load offset=16
                            local.tee $l5
                            br_if $L26
                          end
                          local.get $l11
                          i32.const 0
                          i32.store
                          br $B1
                        end
                        i32.const -1
                        local.set $l3
                        local.get $p0
                        i32.const -65
                        i32.gt_u
                        br_if $B9
                        local.get $p0
                        i32.const 11
                        i32.add
                        local.tee $l4
                        i32.const -8
                        i32.and
                        local.set $l3
                        i32.const 0
                        i32.load offset=67856
                        local.tee $l10
                        i32.eqz
                        br_if $B9
                        i32.const 31
                        local.set $l6
                        block $B27
                          local.get $p0
                          i32.const 16777204
                          i32.gt_u
                          br_if $B27
                          local.get $l3
                          i32.const 38
                          local.get $l4
                          i32.const 8
                          i32.shr_u
                          i32.clz
                          local.tee $p0
                          i32.sub
                          i32.shr_u
                          i32.const 1
                          i32.and
                          local.get $p0
                          i32.const 1
                          i32.shl
                          i32.sub
                          i32.const 62
                          i32.add
                          local.set $l6
                        end
                        i32.const 0
                        local.get $l3
                        i32.sub
                        local.set $l4
                        block $B28
                          block $B29
                            block $B30
                              block $B31
                                local.get $l6
                                i32.const 2
                                i32.shl
                                i32.const 68156
                                i32.add
                                i32.load
                                local.tee $l5
                                br_if $B31
                                i32.const 0
                                local.set $p0
                                i32.const 0
                                local.set $l8
                                br $B30
                              end
                              i32.const 0
                              local.set $p0
                              local.get $l3
                              i32.const 0
                              i32.const 25
                              local.get $l6
                              i32.const 1
                              i32.shr_u
                              i32.sub
                              local.get $l6
                              i32.const 31
                              i32.eq
                              select
                              i32.shl
                              local.set $l7
                              i32.const 0
                              local.set $l8
                              loop $L32
                                block $B33
                                  local.get $l5
                                  i32.load offset=4
                                  i32.const -8
                                  i32.and
                                  local.get $l3
                                  i32.sub
                                  local.tee $l2
                                  local.get $l4
                                  i32.ge_u
                                  br_if $B33
                                  local.get $l2
                                  local.set $l4
                                  local.get $l5
                                  local.set $l8
                                  local.get $l2
                                  br_if $B33
                                  i32.const 0
                                  local.set $l4
                                  local.get $l5
                                  local.set $l8
                                  local.get $l5
                                  local.set $p0
                                  br $B29
                                end
                                local.get $p0
                                local.get $l5
                                i32.load offset=20
                                local.tee $l2
                                local.get $l2
                                local.get $l5
                                local.get $l7
                                i32.const 29
                                i32.shr_u
                                i32.const 4
                                i32.and
                                i32.add
                                i32.load offset=16
                                local.tee $l11
                                i32.eq
                                select
                                local.get $p0
                                local.get $l2
                                select
                                local.set $p0
                                local.get $l7
                                i32.const 1
                                i32.shl
                                local.set $l7
                                local.get $l11
                                local.set $l5
                                local.get $l11
                                br_if $L32
                              end
                            end
                            block $B34
                              local.get $p0
                              local.get $l8
                              i32.or
                              br_if $B34
                              i32.const 0
                              local.set $l8
                              i32.const 2
                              local.get $l6
                              i32.shl
                              local.tee $p0
                              i32.const 0
                              local.get $p0
                              i32.sub
                              i32.or
                              local.get $l10
                              i32.and
                              local.tee $p0
                              i32.eqz
                              br_if $B9
                              local.get $p0
                              i32.ctz
                              i32.const 2
                              i32.shl
                              i32.const 68156
                              i32.add
                              i32.load
                              local.set $p0
                            end
                            local.get $p0
                            i32.eqz
                            br_if $B28
                          end
                          loop $L35
                            local.get $p0
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.get $l3
                            i32.sub
                            local.tee $l2
                            local.get $l4
                            i32.lt_u
                            local.set $l7
                            block $B36
                              local.get $p0
                              i32.load offset=16
                              local.tee $l5
                              br_if $B36
                              local.get $p0
                              i32.load offset=20
                              local.set $l5
                            end
                            local.get $l2
                            local.get $l4
                            local.get $l7
                            select
                            local.set $l4
                            local.get $p0
                            local.get $l8
                            local.get $l7
                            select
                            local.set $l8
                            local.get $l5
                            local.set $p0
                            local.get $l5
                            br_if $L35
                          end
                        end
                        local.get $l8
                        i32.eqz
                        br_if $B9
                        local.get $l4
                        i32.const 0
                        i32.load offset=67860
                        local.get $l3
                        i32.sub
                        i32.ge_u
                        br_if $B9
                        local.get $l8
                        i32.load offset=24
                        local.set $l11
                        block $B37
                          local.get $l8
                          i32.load offset=12
                          local.tee $p0
                          local.get $l8
                          i32.eq
                          br_if $B37
                          local.get $l8
                          i32.load offset=8
                          local.tee $l5
                          local.get $p0
                          i32.store offset=12
                          local.get $p0
                          local.get $l5
                          i32.store offset=8
                          br $B2
                        end
                        block $B38
                          block $B39
                            local.get $l8
                            i32.load offset=20
                            local.tee $l5
                            i32.eqz
                            br_if $B39
                            local.get $l8
                            i32.const 20
                            i32.add
                            local.set $l7
                            br $B38
                          end
                          local.get $l8
                          i32.load offset=16
                          local.tee $l5
                          i32.eqz
                          br_if $B7
                          local.get $l8
                          i32.const 16
                          i32.add
                          local.set $l7
                        end
                        loop $L40
                          local.get $l7
                          local.set $l2
                          local.get $l5
                          local.tee $p0
                          i32.const 20
                          i32.add
                          local.set $l7
                          local.get $p0
                          i32.load offset=20
                          local.tee $l5
                          br_if $L40
                          local.get $p0
                          i32.const 16
                          i32.add
                          local.set $l7
                          local.get $p0
                          i32.load offset=16
                          local.tee $l5
                          br_if $L40
                        end
                        local.get $l2
                        i32.const 0
                        i32.store
                        br $B2
                      end
                      block $B41
                        i32.const 0
                        i32.load offset=67860
                        local.tee $p0
                        local.get $l3
                        i32.lt_u
                        br_if $B41
                        i32.const 0
                        i32.load offset=67872
                        local.set $l4
                        block $B42
                          block $B43
                            local.get $p0
                            local.get $l3
                            i32.sub
                            local.tee $l5
                            i32.const 16
                            i32.lt_u
                            br_if $B43
                            local.get $l4
                            local.get $l3
                            i32.add
                            local.tee $l7
                            local.get $l5
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get $l4
                            local.get $p0
                            i32.add
                            local.get $l5
                            i32.store
                            local.get $l4
                            local.get $l3
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            br $B42
                          end
                          local.get $l4
                          local.get $p0
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get $l4
                          local.get $p0
                          i32.add
                          local.tee $p0
                          local.get $p0
                          i32.load offset=4
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          i32.const 0
                          local.set $l7
                          i32.const 0
                          local.set $l5
                        end
                        i32.const 0
                        local.get $l5
                        i32.store offset=67860
                        i32.const 0
                        local.get $l7
                        i32.store offset=67872
                        local.get $l4
                        i32.const 8
                        i32.add
                        local.set $p0
                        br $B0
                      end
                      block $B44
                        i32.const 0
                        i32.load offset=67864
                        local.tee $l7
                        local.get $l3
                        i32.le_u
                        br_if $B44
                        i32.const 0
                        local.get $l7
                        local.get $l3
                        i32.sub
                        local.tee $l4
                        i32.store offset=67864
                        i32.const 0
                        i32.const 0
                        i32.load offset=67876
                        local.tee $p0
                        local.get $l3
                        i32.add
                        local.tee $l5
                        i32.store offset=67876
                        local.get $l5
                        local.get $l4
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get $p0
                        local.get $l3
                        i32.const 3
                        i32.or
                        i32.store offset=4
                        local.get $p0
                        i32.const 8
                        i32.add
                        local.set $p0
                        br $B0
                      end
                      block $B45
                        block $B46
                          i32.const 0
                          i32.load offset=68324
                          i32.eqz
                          br_if $B46
                          i32.const 0
                          i32.load offset=68332
                          local.set $l4
                          br $B45
                        end
                        i32.const 0
                        i64.const -1
                        i64.store offset=68336 align=4
                        i32.const 0
                        i64.const 17592186048512
                        i64.store offset=68328 align=4
                        i32.const 0
                        local.get $l1
                        i32.const 12
                        i32.add
                        i32.const -16
                        i32.and
                        i32.const 1431655768
                        i32.xor
                        i32.store offset=68324
                        i32.const 0
                        i32.const 0
                        i32.store offset=68344
                        i32.const 0
                        i32.const 0
                        i32.store offset=68296
                        i32.const 4096
                        local.set $l4
                      end
                      i32.const 0
                      local.set $p0
                      local.get $l4
                      local.get $l3
                      i32.const 47
                      i32.add
                      local.tee $l6
                      i32.add
                      local.tee $l2
                      i32.const 0
                      local.get $l4
                      i32.sub
                      local.tee $l11
                      i32.and
                      local.tee $l8
                      local.get $l3
                      i32.le_u
                      br_if $B0
                      i32.const 0
                      local.set $p0
                      block $B47
                        i32.const 0
                        i32.load offset=68292
                        local.tee $l4
                        i32.eqz
                        br_if $B47
                        i32.const 0
                        i32.load offset=68284
                        local.tee $l5
                        local.get $l8
                        i32.add
                        local.tee $l10
                        local.get $l5
                        i32.le_u
                        br_if $B0
                        local.get $l10
                        local.get $l4
                        i32.gt_u
                        br_if $B0
                      end
                      block $B48
                        block $B49
                          i32.const 0
                          i32.load8_u offset=68296
                          i32.const 4
                          i32.and
                          br_if $B49
                          block $B50
                            block $B51
                              block $B52
                                block $B53
                                  block $B54
                                    i32.const 0
                                    i32.load offset=67876
                                    local.tee $l4
                                    i32.eqz
                                    br_if $B54
                                    i32.const 68300
                                    local.set $p0
                                    loop $L55
                                      block $B56
                                        local.get $l4
                                        local.get $p0
                                        i32.load
                                        local.tee $l5
                                        i32.lt_u
                                        br_if $B56
                                        local.get $l4
                                        local.get $l5
                                        local.get $p0
                                        i32.load offset=4
                                        i32.add
                                        i32.lt_u
                                        br_if $B53
                                      end
                                      local.get $p0
                                      i32.load offset=8
                                      local.tee $p0
                                      br_if $L55
                                    end
                                  end
                                  i32.const 0
                                  call $f26
                                  local.tee $l7
                                  i32.const -1
                                  i32.eq
                                  br_if $B50
                                  local.get $l8
                                  local.set $l2
                                  block $B57
                                    i32.const 0
                                    i32.load offset=68328
                                    local.tee $p0
                                    i32.const -1
                                    i32.add
                                    local.tee $l4
                                    local.get $l7
                                    i32.and
                                    i32.eqz
                                    br_if $B57
                                    local.get $l8
                                    local.get $l7
                                    i32.sub
                                    local.get $l4
                                    local.get $l7
                                    i32.add
                                    i32.const 0
                                    local.get $p0
                                    i32.sub
                                    i32.and
                                    i32.add
                                    local.set $l2
                                  end
                                  local.get $l2
                                  local.get $l3
                                  i32.le_u
                                  br_if $B50
                                  block $B58
                                    i32.const 0
                                    i32.load offset=68292
                                    local.tee $p0
                                    i32.eqz
                                    br_if $B58
                                    i32.const 0
                                    i32.load offset=68284
                                    local.tee $l4
                                    local.get $l2
                                    i32.add
                                    local.tee $l5
                                    local.get $l4
                                    i32.le_u
                                    br_if $B50
                                    local.get $l5
                                    local.get $p0
                                    i32.gt_u
                                    br_if $B50
                                  end
                                  local.get $l2
                                  call $f26
                                  local.tee $p0
                                  local.get $l7
                                  i32.ne
                                  br_if $B52
                                  br $B48
                                end
                                local.get $l2
                                local.get $l7
                                i32.sub
                                local.get $l11
                                i32.and
                                local.tee $l2
                                call $f26
                                local.tee $l7
                                local.get $p0
                                i32.load
                                local.get $p0
                                i32.load offset=4
                                i32.add
                                i32.eq
                                br_if $B51
                                local.get $l7
                                local.set $p0
                              end
                              local.get $p0
                              i32.const -1
                              i32.eq
                              br_if $B50
                              block $B59
                                local.get $l2
                                local.get $l3
                                i32.const 48
                                i32.add
                                i32.lt_u
                                br_if $B59
                                local.get $p0
                                local.set $l7
                                br $B48
                              end
                              local.get $l6
                              local.get $l2
                              i32.sub
                              i32.const 0
                              i32.load offset=68332
                              local.tee $l4
                              i32.add
                              i32.const 0
                              local.get $l4
                              i32.sub
                              i32.and
                              local.tee $l4
                              call $f26
                              i32.const -1
                              i32.eq
                              br_if $B50
                              local.get $l4
                              local.get $l2
                              i32.add
                              local.set $l2
                              local.get $p0
                              local.set $l7
                              br $B48
                            end
                            local.get $l7
                            i32.const -1
                            i32.ne
                            br_if $B48
                          end
                          i32.const 0
                          i32.const 0
                          i32.load offset=68296
                          i32.const 4
                          i32.or
                          i32.store offset=68296
                        end
                        local.get $l8
                        call $f26
                        local.set $l7
                        i32.const 0
                        call $f26
                        local.set $p0
                        local.get $l7
                        i32.const -1
                        i32.eq
                        br_if $B4
                        local.get $p0
                        i32.const -1
                        i32.eq
                        br_if $B4
                        local.get $l7
                        local.get $p0
                        i32.ge_u
                        br_if $B4
                        local.get $p0
                        local.get $l7
                        i32.sub
                        local.tee $l2
                        local.get $l3
                        i32.const 40
                        i32.add
                        i32.le_u
                        br_if $B4
                      end
                      i32.const 0
                      i32.const 0
                      i32.load offset=68284
                      local.get $l2
                      i32.add
                      local.tee $p0
                      i32.store offset=68284
                      block $B60
                        local.get $p0
                        i32.const 0
                        i32.load offset=68288
                        i32.le_u
                        br_if $B60
                        i32.const 0
                        local.get $p0
                        i32.store offset=68288
                      end
                      block $B61
                        block $B62
                          i32.const 0
                          i32.load offset=67876
                          local.tee $l4
                          i32.eqz
                          br_if $B62
                          i32.const 68300
                          local.set $p0
                          loop $L63
                            local.get $l7
                            local.get $p0
                            i32.load
                            local.tee $l5
                            local.get $p0
                            i32.load offset=4
                            local.tee $l8
                            i32.add
                            i32.eq
                            br_if $B61
                            local.get $p0
                            i32.load offset=8
                            local.tee $p0
                            br_if $L63
                            br $B6
                          end
                          unreachable
                        end
                        block $B64
                          block $B65
                            i32.const 0
                            i32.load offset=67868
                            local.tee $p0
                            i32.eqz
                            br_if $B65
                            local.get $l7
                            local.get $p0
                            i32.ge_u
                            br_if $B64
                          end
                          i32.const 0
                          local.get $l7
                          i32.store offset=67868
                        end
                        i32.const 0
                        local.set $p0
                        i32.const 0
                        local.get $l2
                        i32.store offset=68304
                        i32.const 0
                        local.get $l7
                        i32.store offset=68300
                        i32.const 0
                        i32.const -1
                        i32.store offset=67884
                        i32.const 0
                        i32.const 0
                        i32.load offset=68324
                        i32.store offset=67888
                        i32.const 0
                        i32.const 0
                        i32.store offset=68312
                        loop $L66
                          local.get $p0
                          i32.const 3
                          i32.shl
                          local.tee $l4
                          i32.const 67900
                          i32.add
                          local.get $l4
                          i32.const 67892
                          i32.add
                          local.tee $l5
                          i32.store
                          local.get $l4
                          i32.const 67904
                          i32.add
                          local.get $l5
                          i32.store
                          local.get $p0
                          i32.const 1
                          i32.add
                          local.tee $p0
                          i32.const 32
                          i32.ne
                          br_if $L66
                        end
                        i32.const 0
                        local.get $l2
                        i32.const -40
                        i32.add
                        local.tee $p0
                        i32.const -8
                        local.get $l7
                        i32.sub
                        i32.const 7
                        i32.and
                        local.tee $l4
                        i32.sub
                        local.tee $l5
                        i32.store offset=67864
                        i32.const 0
                        local.get $l7
                        local.get $l4
                        i32.add
                        local.tee $l4
                        i32.store offset=67876
                        local.get $l4
                        local.get $l5
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get $l7
                        local.get $p0
                        i32.add
                        i32.const 40
                        i32.store offset=4
                        i32.const 0
                        i32.const 0
                        i32.load offset=68340
                        i32.store offset=67880
                        br $B5
                      end
                      local.get $l4
                      local.get $l7
                      i32.ge_u
                      br_if $B6
                      local.get $l4
                      local.get $l5
                      i32.lt_u
                      br_if $B6
                      local.get $p0
                      i32.load offset=12
                      i32.const 8
                      i32.and
                      br_if $B6
                      local.get $p0
                      local.get $l8
                      local.get $l2
                      i32.add
                      i32.store offset=4
                      i32.const 0
                      local.get $l4
                      i32.const -8
                      local.get $l4
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee $p0
                      i32.add
                      local.tee $l5
                      i32.store offset=67876
                      i32.const 0
                      i32.const 0
                      i32.load offset=67864
                      local.get $l2
                      i32.add
                      local.tee $l7
                      local.get $p0
                      i32.sub
                      local.tee $p0
                      i32.store offset=67864
                      local.get $l5
                      local.get $p0
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get $l4
                      local.get $l7
                      i32.add
                      i32.const 40
                      i32.store offset=4
                      i32.const 0
                      i32.const 0
                      i32.load offset=68340
                      i32.store offset=67880
                      br $B5
                    end
                    i32.const 0
                    local.set $p0
                    br $B1
                  end
                  i32.const 0
                  local.set $p0
                  br $B2
                end
                block $B67
                  local.get $l7
                  i32.const 0
                  i32.load offset=67868
                  i32.ge_u
                  br_if $B67
                  i32.const 0
                  local.get $l7
                  i32.store offset=67868
                end
                local.get $l7
                local.get $l2
                i32.add
                local.set $l5
                i32.const 68300
                local.set $p0
                block $B68
                  block $B69
                    loop $L70
                      local.get $p0
                      i32.load
                      local.tee $l8
                      local.get $l5
                      i32.eq
                      br_if $B69
                      local.get $p0
                      i32.load offset=8
                      local.tee $p0
                      br_if $L70
                      br $B68
                    end
                    unreachable
                  end
                  local.get $p0
                  i32.load8_u offset=12
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if $B3
                end
                i32.const 68300
                local.set $p0
                block $B71
                  loop $L72
                    block $B73
                      local.get $l4
                      local.get $p0
                      i32.load
                      local.tee $l5
                      i32.lt_u
                      br_if $B73
                      local.get $l4
                      local.get $l5
                      local.get $p0
                      i32.load offset=4
                      i32.add
                      local.tee $l5
                      i32.lt_u
                      br_if $B71
                    end
                    local.get $p0
                    i32.load offset=8
                    local.set $p0
                    br $L72
                  end
                  unreachable
                end
                i32.const 0
                local.get $l2
                i32.const -40
                i32.add
                local.tee $p0
                i32.const -8
                local.get $l7
                i32.sub
                i32.const 7
                i32.and
                local.tee $l8
                i32.sub
                local.tee $l11
                i32.store offset=67864
                i32.const 0
                local.get $l7
                local.get $l8
                i32.add
                local.tee $l8
                i32.store offset=67876
                local.get $l8
                local.get $l11
                i32.const 1
                i32.or
                i32.store offset=4
                local.get $l7
                local.get $p0
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 0
                i32.const 0
                i32.load offset=68340
                i32.store offset=67880
                local.get $l4
                local.get $l5
                i32.const 39
                local.get $l5
                i32.sub
                i32.const 7
                i32.and
                i32.add
                i32.const -47
                i32.add
                local.tee $p0
                local.get $p0
                local.get $l4
                i32.const 16
                i32.add
                i32.lt_u
                select
                local.tee $l8
                i32.const 27
                i32.store offset=4
                local.get $l8
                i32.const 16
                i32.add
                i32.const 0
                i64.load offset=68308 align=4
                i64.store align=4
                local.get $l8
                i32.const 0
                i64.load offset=68300 align=4
                i64.store offset=8 align=4
                i32.const 0
                local.get $l8
                i32.const 8
                i32.add
                i32.store offset=68308
                i32.const 0
                local.get $l2
                i32.store offset=68304
                i32.const 0
                local.get $l7
                i32.store offset=68300
                i32.const 0
                i32.const 0
                i32.store offset=68312
                local.get $l8
                i32.const 24
                i32.add
                local.set $p0
                loop $L74
                  local.get $p0
                  i32.const 7
                  i32.store offset=4
                  local.get $p0
                  i32.const 8
                  i32.add
                  local.set $l7
                  local.get $p0
                  i32.const 4
                  i32.add
                  local.set $p0
                  local.get $l7
                  local.get $l5
                  i32.lt_u
                  br_if $L74
                end
                local.get $l8
                local.get $l4
                i32.eq
                br_if $B5
                local.get $l8
                local.get $l8
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
                local.get $l4
                local.get $l8
                local.get $l4
                i32.sub
                local.tee $l7
                i32.const 1
                i32.or
                i32.store offset=4
                local.get $l8
                local.get $l7
                i32.store
                block $B75
                  block $B76
                    local.get $l7
                    i32.const 255
                    i32.gt_u
                    br_if $B76
                    local.get $l7
                    i32.const -8
                    i32.and
                    i32.const 67892
                    i32.add
                    local.set $p0
                    block $B77
                      block $B78
                        i32.const 0
                        i32.load offset=67852
                        local.tee $l5
                        i32.const 1
                        local.get $l7
                        i32.const 3
                        i32.shr_u
                        i32.shl
                        local.tee $l7
                        i32.and
                        br_if $B78
                        i32.const 0
                        local.get $l5
                        local.get $l7
                        i32.or
                        i32.store offset=67852
                        local.get $p0
                        local.set $l5
                        br $B77
                      end
                      local.get $p0
                      i32.load offset=8
                      local.set $l5
                    end
                    local.get $p0
                    local.get $l4
                    i32.store offset=8
                    local.get $l5
                    local.get $l4
                    i32.store offset=12
                    i32.const 12
                    local.set $l7
                    i32.const 8
                    local.set $l8
                    br $B75
                  end
                  i32.const 31
                  local.set $p0
                  block $B79
                    local.get $l7
                    i32.const 16777215
                    i32.gt_u
                    br_if $B79
                    local.get $l7
                    i32.const 38
                    local.get $l7
                    i32.const 8
                    i32.shr_u
                    i32.clz
                    local.tee $p0
                    i32.sub
                    i32.shr_u
                    i32.const 1
                    i32.and
                    local.get $p0
                    i32.const 1
                    i32.shl
                    i32.sub
                    i32.const 62
                    i32.add
                    local.set $p0
                  end
                  local.get $l4
                  local.get $p0
                  i32.store offset=28
                  local.get $l4
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get $p0
                  i32.const 2
                  i32.shl
                  i32.const 68156
                  i32.add
                  local.set $l5
                  block $B80
                    block $B81
                      block $B82
                        i32.const 0
                        i32.load offset=67856
                        local.tee $l8
                        i32.const 1
                        local.get $p0
                        i32.shl
                        local.tee $l2
                        i32.and
                        br_if $B82
                        i32.const 0
                        local.get $l8
                        local.get $l2
                        i32.or
                        i32.store offset=67856
                        local.get $l5
                        local.get $l4
                        i32.store
                        local.get $l4
                        local.get $l5
                        i32.store offset=24
                        br $B81
                      end
                      local.get $l7
                      i32.const 0
                      i32.const 25
                      local.get $p0
                      i32.const 1
                      i32.shr_u
                      i32.sub
                      local.get $p0
                      i32.const 31
                      i32.eq
                      select
                      i32.shl
                      local.set $p0
                      local.get $l5
                      i32.load
                      local.set $l8
                      loop $L83
                        local.get $l8
                        local.tee $l5
                        i32.load offset=4
                        i32.const -8
                        i32.and
                        local.get $l7
                        i32.eq
                        br_if $B80
                        local.get $p0
                        i32.const 29
                        i32.shr_u
                        local.set $l8
                        local.get $p0
                        i32.const 1
                        i32.shl
                        local.set $p0
                        local.get $l5
                        local.get $l8
                        i32.const 4
                        i32.and
                        i32.add
                        local.tee $l2
                        i32.load offset=16
                        local.tee $l8
                        br_if $L83
                      end
                      local.get $l2
                      i32.const 16
                      i32.add
                      local.get $l4
                      i32.store
                      local.get $l4
                      local.get $l5
                      i32.store offset=24
                    end
                    i32.const 8
                    local.set $l7
                    i32.const 12
                    local.set $l8
                    local.get $l4
                    local.set $l5
                    local.get $l4
                    local.set $p0
                    br $B75
                  end
                  local.get $l5
                  i32.load offset=8
                  local.tee $p0
                  local.get $l4
                  i32.store offset=12
                  local.get $l5
                  local.get $l4
                  i32.store offset=8
                  local.get $l4
                  local.get $p0
                  i32.store offset=8
                  i32.const 0
                  local.set $p0
                  i32.const 24
                  local.set $l7
                  i32.const 12
                  local.set $l8
                end
                local.get $l4
                local.get $l8
                i32.add
                local.get $l5
                i32.store
                local.get $l4
                local.get $l7
                i32.add
                local.get $p0
                i32.store
              end
              i32.const 0
              i32.load offset=67864
              local.tee $p0
              local.get $l3
              i32.le_u
              br_if $B4
              i32.const 0
              local.get $p0
              local.get $l3
              i32.sub
              local.tee $l4
              i32.store offset=67864
              i32.const 0
              i32.const 0
              i32.load offset=67876
              local.tee $p0
              local.get $l3
              i32.add
              local.tee $l5
              i32.store offset=67876
              local.get $l5
              local.get $l4
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $p0
              local.get $l3
              i32.const 3
              i32.or
              i32.store offset=4
              local.get $p0
              i32.const 8
              i32.add
              local.set $p0
              br $B0
            end
            call $f21
            i32.const 48
            i32.store
            i32.const 0
            local.set $p0
            br $B0
          end
          local.get $p0
          local.get $l7
          i32.store
          local.get $p0
          local.get $p0
          i32.load offset=4
          local.get $l2
          i32.add
          i32.store offset=4
          local.get $l7
          local.get $l8
          local.get $l3
          call $f25
          local.set $p0
          br $B0
        end
        block $B84
          local.get $l11
          i32.eqz
          br_if $B84
          block $B85
            block $B86
              local.get $l8
              local.get $l8
              i32.load offset=28
              local.tee $l7
              i32.const 2
              i32.shl
              i32.const 68156
              i32.add
              local.tee $l5
              i32.load
              i32.ne
              br_if $B86
              local.get $l5
              local.get $p0
              i32.store
              local.get $p0
              br_if $B85
              i32.const 0
              local.get $l10
              i32.const -2
              local.get $l7
              i32.rotl
              i32.and
              local.tee $l10
              i32.store offset=67856
              br $B84
            end
            block $B87
              block $B88
                local.get $l11
                i32.load offset=16
                local.get $l8
                i32.ne
                br_if $B88
                local.get $l11
                local.get $p0
                i32.store offset=16
                br $B87
              end
              local.get $l11
              local.get $p0
              i32.store offset=20
            end
            local.get $p0
            i32.eqz
            br_if $B84
          end
          local.get $p0
          local.get $l11
          i32.store offset=24
          block $B89
            local.get $l8
            i32.load offset=16
            local.tee $l5
            i32.eqz
            br_if $B89
            local.get $p0
            local.get $l5
            i32.store offset=16
            local.get $l5
            local.get $p0
            i32.store offset=24
          end
          local.get $l8
          i32.load offset=20
          local.tee $l5
          i32.eqz
          br_if $B84
          local.get $p0
          local.get $l5
          i32.store offset=20
          local.get $l5
          local.get $p0
          i32.store offset=24
        end
        block $B90
          block $B91
            local.get $l4
            i32.const 15
            i32.gt_u
            br_if $B91
            local.get $l8
            local.get $l4
            local.get $l3
            i32.add
            local.tee $p0
            i32.const 3
            i32.or
            i32.store offset=4
            local.get $l8
            local.get $p0
            i32.add
            local.tee $p0
            local.get $p0
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br $B90
          end
          local.get $l8
          local.get $l3
          i32.const 3
          i32.or
          i32.store offset=4
          local.get $l8
          local.get $l3
          i32.add
          local.tee $l7
          local.get $l4
          i32.const 1
          i32.or
          i32.store offset=4
          local.get $l7
          local.get $l4
          i32.add
          local.get $l4
          i32.store
          block $B92
            local.get $l4
            i32.const 255
            i32.gt_u
            br_if $B92
            local.get $l4
            i32.const -8
            i32.and
            i32.const 67892
            i32.add
            local.set $p0
            block $B93
              block $B94
                i32.const 0
                i32.load offset=67852
                local.tee $l3
                i32.const 1
                local.get $l4
                i32.const 3
                i32.shr_u
                i32.shl
                local.tee $l4
                i32.and
                br_if $B94
                i32.const 0
                local.get $l3
                local.get $l4
                i32.or
                i32.store offset=67852
                local.get $p0
                local.set $l4
                br $B93
              end
              local.get $p0
              i32.load offset=8
              local.set $l4
            end
            local.get $p0
            local.get $l7
            i32.store offset=8
            local.get $l4
            local.get $l7
            i32.store offset=12
            local.get $l7
            local.get $p0
            i32.store offset=12
            local.get $l7
            local.get $l4
            i32.store offset=8
            br $B90
          end
          i32.const 31
          local.set $p0
          block $B95
            local.get $l4
            i32.const 16777215
            i32.gt_u
            br_if $B95
            local.get $l4
            i32.const 38
            local.get $l4
            i32.const 8
            i32.shr_u
            i32.clz
            local.tee $p0
            i32.sub
            i32.shr_u
            i32.const 1
            i32.and
            local.get $p0
            i32.const 1
            i32.shl
            i32.sub
            i32.const 62
            i32.add
            local.set $p0
          end
          local.get $l7
          local.get $p0
          i32.store offset=28
          local.get $l7
          i64.const 0
          i64.store offset=16 align=4
          local.get $p0
          i32.const 2
          i32.shl
          i32.const 68156
          i32.add
          local.set $l3
          block $B96
            block $B97
              block $B98
                local.get $l10
                i32.const 1
                local.get $p0
                i32.shl
                local.tee $l5
                i32.and
                br_if $B98
                i32.const 0
                local.get $l10
                local.get $l5
                i32.or
                i32.store offset=67856
                local.get $l3
                local.get $l7
                i32.store
                local.get $l7
                local.get $l3
                i32.store offset=24
                br $B97
              end
              local.get $l4
              i32.const 0
              i32.const 25
              local.get $p0
              i32.const 1
              i32.shr_u
              i32.sub
              local.get $p0
              i32.const 31
              i32.eq
              select
              i32.shl
              local.set $p0
              local.get $l3
              i32.load
              local.set $l5
              loop $L99
                local.get $l5
                local.tee $l3
                i32.load offset=4
                i32.const -8
                i32.and
                local.get $l4
                i32.eq
                br_if $B96
                local.get $p0
                i32.const 29
                i32.shr_u
                local.set $l5
                local.get $p0
                i32.const 1
                i32.shl
                local.set $p0
                local.get $l3
                local.get $l5
                i32.const 4
                i32.and
                i32.add
                local.tee $l2
                i32.load offset=16
                local.tee $l5
                br_if $L99
              end
              local.get $l2
              i32.const 16
              i32.add
              local.get $l7
              i32.store
              local.get $l7
              local.get $l3
              i32.store offset=24
            end
            local.get $l7
            local.get $l7
            i32.store offset=12
            local.get $l7
            local.get $l7
            i32.store offset=8
            br $B90
          end
          local.get $l3
          i32.load offset=8
          local.tee $p0
          local.get $l7
          i32.store offset=12
          local.get $l3
          local.get $l7
          i32.store offset=8
          local.get $l7
          i32.const 0
          i32.store offset=24
          local.get $l7
          local.get $l3
          i32.store offset=12
          local.get $l7
          local.get $p0
          i32.store offset=8
        end
        local.get $l8
        i32.const 8
        i32.add
        local.set $p0
        br $B0
      end
      block $B100
        local.get $l10
        i32.eqz
        br_if $B100
        block $B101
          block $B102
            local.get $l7
            local.get $l7
            i32.load offset=28
            local.tee $l8
            i32.const 2
            i32.shl
            i32.const 68156
            i32.add
            local.tee $l5
            i32.load
            i32.ne
            br_if $B102
            local.get $l5
            local.get $p0
            i32.store
            local.get $p0
            br_if $B101
            i32.const 0
            local.get $l9
            i32.const -2
            local.get $l8
            i32.rotl
            i32.and
            i32.store offset=67856
            br $B100
          end
          block $B103
            block $B104
              local.get $l10
              i32.load offset=16
              local.get $l7
              i32.ne
              br_if $B104
              local.get $l10
              local.get $p0
              i32.store offset=16
              br $B103
            end
            local.get $l10
            local.get $p0
            i32.store offset=20
          end
          local.get $p0
          i32.eqz
          br_if $B100
        end
        local.get $p0
        local.get $l10
        i32.store offset=24
        block $B105
          local.get $l7
          i32.load offset=16
          local.tee $l5
          i32.eqz
          br_if $B105
          local.get $p0
          local.get $l5
          i32.store offset=16
          local.get $l5
          local.get $p0
          i32.store offset=24
        end
        local.get $l7
        i32.load offset=20
        local.tee $l5
        i32.eqz
        br_if $B100
        local.get $p0
        local.get $l5
        i32.store offset=20
        local.get $l5
        local.get $p0
        i32.store offset=24
      end
      block $B106
        block $B107
          local.get $l4
          i32.const 15
          i32.gt_u
          br_if $B107
          local.get $l7
          local.get $l4
          local.get $l3
          i32.add
          local.tee $p0
          i32.const 3
          i32.or
          i32.store offset=4
          local.get $l7
          local.get $p0
          i32.add
          local.tee $p0
          local.get $p0
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          br $B106
        end
        local.get $l7
        local.get $l3
        i32.const 3
        i32.or
        i32.store offset=4
        local.get $l7
        local.get $l3
        i32.add
        local.tee $l3
        local.get $l4
        i32.const 1
        i32.or
        i32.store offset=4
        local.get $l3
        local.get $l4
        i32.add
        local.get $l4
        i32.store
        block $B108
          local.get $l6
          i32.eqz
          br_if $B108
          local.get $l6
          i32.const -8
          i32.and
          i32.const 67892
          i32.add
          local.set $l5
          i32.const 0
          i32.load offset=67872
          local.set $p0
          block $B109
            block $B110
              i32.const 1
              local.get $l6
              i32.const 3
              i32.shr_u
              i32.shl
              local.tee $l8
              local.get $l2
              i32.and
              br_if $B110
              i32.const 0
              local.get $l8
              local.get $l2
              i32.or
              i32.store offset=67852
              local.get $l5
              local.set $l8
              br $B109
            end
            local.get $l5
            i32.load offset=8
            local.set $l8
          end
          local.get $l5
          local.get $p0
          i32.store offset=8
          local.get $l8
          local.get $p0
          i32.store offset=12
          local.get $p0
          local.get $l5
          i32.store offset=12
          local.get $p0
          local.get $l8
          i32.store offset=8
        end
        i32.const 0
        local.get $l3
        i32.store offset=67872
        i32.const 0
        local.get $l4
        i32.store offset=67860
      end
      local.get $l7
      i32.const 8
      i32.add
      local.set $p0
    end
    local.get $l1
    i32.const 16
    i32.add
    global.set $g0
    local.get $p0)
  (func $f25 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    local.get $p0
    i32.const -8
    local.get $p0
    i32.sub
    i32.const 7
    i32.and
    i32.add
    local.tee $l3
    local.get $p2
    i32.const 3
    i32.or
    i32.store offset=4
    local.get $p1
    i32.const -8
    local.get $p1
    i32.sub
    i32.const 7
    i32.and
    i32.add
    local.tee $l4
    local.get $l3
    local.get $p2
    i32.add
    local.tee $l5
    i32.sub
    local.set $p0
    block $B0
      block $B1
        local.get $l4
        i32.const 0
        i32.load offset=67876
        i32.ne
        br_if $B1
        i32.const 0
        local.get $l5
        i32.store offset=67876
        i32.const 0
        i32.const 0
        i32.load offset=67864
        local.get $p0
        i32.add
        local.tee $p2
        i32.store offset=67864
        local.get $l5
        local.get $p2
        i32.const 1
        i32.or
        i32.store offset=4
        br $B0
      end
      block $B2
        local.get $l4
        i32.const 0
        i32.load offset=67872
        i32.ne
        br_if $B2
        i32.const 0
        local.get $l5
        i32.store offset=67872
        i32.const 0
        i32.const 0
        i32.load offset=67860
        local.get $p0
        i32.add
        local.tee $p2
        i32.store offset=67860
        local.get $l5
        local.get $p2
        i32.const 1
        i32.or
        i32.store offset=4
        local.get $l5
        local.get $p2
        i32.add
        local.get $p2
        i32.store
        br $B0
      end
      block $B3
        local.get $l4
        i32.load offset=4
        local.tee $p1
        i32.const 3
        i32.and
        i32.const 1
        i32.ne
        br_if $B3
        local.get $p1
        i32.const -8
        i32.and
        local.set $l6
        local.get $l4
        i32.load offset=12
        local.set $p2
        block $B4
          block $B5
            local.get $p1
            i32.const 255
            i32.gt_u
            br_if $B5
            block $B6
              local.get $p2
              local.get $l4
              i32.load offset=8
              local.tee $l7
              i32.ne
              br_if $B6
              i32.const 0
              i32.const 0
              i32.load offset=67852
              i32.const -2
              local.get $p1
              i32.const 3
              i32.shr_u
              i32.rotl
              i32.and
              i32.store offset=67852
              br $B4
            end
            local.get $l7
            local.get $p2
            i32.store offset=12
            local.get $p2
            local.get $l7
            i32.store offset=8
            br $B4
          end
          local.get $l4
          i32.load offset=24
          local.set $l8
          block $B7
            block $B8
              local.get $p2
              local.get $l4
              i32.eq
              br_if $B8
              local.get $l4
              i32.load offset=8
              local.tee $p1
              local.get $p2
              i32.store offset=12
              local.get $p2
              local.get $p1
              i32.store offset=8
              br $B7
            end
            block $B9
              block $B10
                block $B11
                  local.get $l4
                  i32.load offset=20
                  local.tee $p1
                  i32.eqz
                  br_if $B11
                  local.get $l4
                  i32.const 20
                  i32.add
                  local.set $l7
                  br $B10
                end
                local.get $l4
                i32.load offset=16
                local.tee $p1
                i32.eqz
                br_if $B9
                local.get $l4
                i32.const 16
                i32.add
                local.set $l7
              end
              loop $L12
                local.get $l7
                local.set $l9
                local.get $p1
                local.tee $p2
                i32.const 20
                i32.add
                local.set $l7
                local.get $p2
                i32.load offset=20
                local.tee $p1
                br_if $L12
                local.get $p2
                i32.const 16
                i32.add
                local.set $l7
                local.get $p2
                i32.load offset=16
                local.tee $p1
                br_if $L12
              end
              local.get $l9
              i32.const 0
              i32.store
              br $B7
            end
            i32.const 0
            local.set $p2
          end
          local.get $l8
          i32.eqz
          br_if $B4
          block $B13
            block $B14
              local.get $l4
              local.get $l4
              i32.load offset=28
              local.tee $l7
              i32.const 2
              i32.shl
              i32.const 68156
              i32.add
              local.tee $p1
              i32.load
              i32.ne
              br_if $B14
              local.get $p1
              local.get $p2
              i32.store
              local.get $p2
              br_if $B13
              i32.const 0
              i32.const 0
              i32.load offset=67856
              i32.const -2
              local.get $l7
              i32.rotl
              i32.and
              i32.store offset=67856
              br $B4
            end
            block $B15
              block $B16
                local.get $l8
                i32.load offset=16
                local.get $l4
                i32.ne
                br_if $B16
                local.get $l8
                local.get $p2
                i32.store offset=16
                br $B15
              end
              local.get $l8
              local.get $p2
              i32.store offset=20
            end
            local.get $p2
            i32.eqz
            br_if $B4
          end
          local.get $p2
          local.get $l8
          i32.store offset=24
          block $B17
            local.get $l4
            i32.load offset=16
            local.tee $p1
            i32.eqz
            br_if $B17
            local.get $p2
            local.get $p1
            i32.store offset=16
            local.get $p1
            local.get $p2
            i32.store offset=24
          end
          local.get $l4
          i32.load offset=20
          local.tee $p1
          i32.eqz
          br_if $B4
          local.get $p2
          local.get $p1
          i32.store offset=20
          local.get $p1
          local.get $p2
          i32.store offset=24
        end
        local.get $l6
        local.get $p0
        i32.add
        local.set $p0
        local.get $l4
        local.get $l6
        i32.add
        local.tee $l4
        i32.load offset=4
        local.set $p1
      end
      local.get $l4
      local.get $p1
      i32.const -2
      i32.and
      i32.store offset=4
      local.get $l5
      local.get $p0
      i32.const 1
      i32.or
      i32.store offset=4
      local.get $l5
      local.get $p0
      i32.add
      local.get $p0
      i32.store
      block $B18
        local.get $p0
        i32.const 255
        i32.gt_u
        br_if $B18
        local.get $p0
        i32.const -8
        i32.and
        i32.const 67892
        i32.add
        local.set $p2
        block $B19
          block $B20
            i32.const 0
            i32.load offset=67852
            local.tee $p1
            i32.const 1
            local.get $p0
            i32.const 3
            i32.shr_u
            i32.shl
            local.tee $p0
            i32.and
            br_if $B20
            i32.const 0
            local.get $p1
            local.get $p0
            i32.or
            i32.store offset=67852
            local.get $p2
            local.set $p0
            br $B19
          end
          local.get $p2
          i32.load offset=8
          local.set $p0
        end
        local.get $p2
        local.get $l5
        i32.store offset=8
        local.get $p0
        local.get $l5
        i32.store offset=12
        local.get $l5
        local.get $p2
        i32.store offset=12
        local.get $l5
        local.get $p0
        i32.store offset=8
        br $B0
      end
      i32.const 31
      local.set $p2
      block $B21
        local.get $p0
        i32.const 16777215
        i32.gt_u
        br_if $B21
        local.get $p0
        i32.const 38
        local.get $p0
        i32.const 8
        i32.shr_u
        i32.clz
        local.tee $p2
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        local.get $p2
        i32.const 1
        i32.shl
        i32.sub
        i32.const 62
        i32.add
        local.set $p2
      end
      local.get $l5
      local.get $p2
      i32.store offset=28
      local.get $l5
      i64.const 0
      i64.store offset=16 align=4
      local.get $p2
      i32.const 2
      i32.shl
      i32.const 68156
      i32.add
      local.set $p1
      block $B22
        block $B23
          block $B24
            i32.const 0
            i32.load offset=67856
            local.tee $l7
            i32.const 1
            local.get $p2
            i32.shl
            local.tee $l4
            i32.and
            br_if $B24
            i32.const 0
            local.get $l7
            local.get $l4
            i32.or
            i32.store offset=67856
            local.get $p1
            local.get $l5
            i32.store
            local.get $l5
            local.get $p1
            i32.store offset=24
            br $B23
          end
          local.get $p0
          i32.const 0
          i32.const 25
          local.get $p2
          i32.const 1
          i32.shr_u
          i32.sub
          local.get $p2
          i32.const 31
          i32.eq
          select
          i32.shl
          local.set $p2
          local.get $p1
          i32.load
          local.set $l7
          loop $L25
            local.get $l7
            local.tee $p1
            i32.load offset=4
            i32.const -8
            i32.and
            local.get $p0
            i32.eq
            br_if $B22
            local.get $p2
            i32.const 29
            i32.shr_u
            local.set $l7
            local.get $p2
            i32.const 1
            i32.shl
            local.set $p2
            local.get $p1
            local.get $l7
            i32.const 4
            i32.and
            i32.add
            local.tee $l4
            i32.load offset=16
            local.tee $l7
            br_if $L25
          end
          local.get $l4
          i32.const 16
          i32.add
          local.get $l5
          i32.store
          local.get $l5
          local.get $p1
          i32.store offset=24
        end
        local.get $l5
        local.get $l5
        i32.store offset=12
        local.get $l5
        local.get $l5
        i32.store offset=8
        br $B0
      end
      local.get $p1
      i32.load offset=8
      local.tee $p2
      local.get $l5
      i32.store offset=12
      local.get $p1
      local.get $l5
      i32.store offset=8
      local.get $l5
      i32.const 0
      i32.store offset=24
      local.get $l5
      local.get $p1
      i32.store offset=12
      local.get $l5
      local.get $p2
      i32.store offset=8
    end
    local.get $l3
    i32.const 8
    i32.add)
  (func $f26 (type $t4) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    i32.const 0
    i32.load offset=67844
    local.tee $l1
    local.get $p0
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee $l2
    i32.add
    local.set $p0
    block $B0
      block $B1
        block $B2
          local.get $l2
          i32.eqz
          br_if $B2
          local.get $p0
          local.get $l1
          i32.le_u
          br_if $B1
        end
        local.get $p0
        call $f23
        i32.le_u
        br_if $B0
        local.get $p0
        call $f22
        br_if $B0
      end
      call $f21
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 0
    local.get $p0
    i32.store offset=67844
    local.get $l1)
  (func $emscripten_stack_init (type $t5)
    i32.const 65536
    global.set $g2
    i32.const 0
    i32.const 15
    i32.add
    i32.const -16
    i32.and
    global.set $g1)
  (func $emscripten_stack_get_free (type $t2) (result i32)
    global.get $g0
    global.get $g1
    i32.sub)
  (func $emscripten_stack_get_base (type $t2) (result i32)
    global.get $g2)
  (func $emscripten_stack_get_end (type $t2) (result i32)
    global.get $g1)
  (func $_emscripten_stack_restore (type $t3) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $emscripten_stack_get_current (type $t2) (result i32)
    global.get $g0)
  (func $f33 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    i32.const 0
    local.get $p0
    local.get $p0
    i32.const 153
    i32.gt_u
    select
    i32.const 1
    i32.shl
    i32.const 67536
    i32.add
    i32.load16_u
    i32.const 65620
    i32.add)
  (func $strerror (type $t4) (param $p0 i32) (result i32)
    local.get $p0
    local.get $p0
    call $f33)
  (table $__indirect_function_table 2 2 funcref)
  (memory $memory 258 258)
  (global $g0 (mut i32) (i32.const 65536))
  (global $g1 (mut i32) (i32.const 0))
  (global $g2 (mut i32) (i32.const 0))
  (global $__heap_base i32 (i32.const 68352))
  (export "memory" (memory 0))
  (export "eval_chacha20" (func $eval_chacha20))
  (export "__indirect_function_table" (table 0))
  (export "malloc" (func $malloc))
  (export "strerror" (func $strerror))
  (export "__heap_base" (global 3))
  (export "emscripten_stack_init" (func $emscripten_stack_init))
  (export "emscripten_stack_get_free" (func $emscripten_stack_get_free))
  (export "emscripten_stack_get_base" (func $emscripten_stack_get_base))
  (export "emscripten_stack_get_end" (func $emscripten_stack_get_end))
  (export "_emscripten_stack_restore" (func $_emscripten_stack_restore))
  (export "emscripten_stack_get_current" (func $emscripten_stack_get_current))
  (elem $e0 (i32.const 1) func $f20)
  (data $d0 (i32.const 65536) "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB\de\ad\be\ef\de\ad\be\ef\de\ad\be\ef\00\00\00\00\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\01\00\00\00No error information\00Illegal byte sequence\00Domain error\00Result not representable\00Not a tty\00Permission denied\00Operation not permitted\00No such file or directory\00No such process\00File exists\00Value too large for data type\00No space left on device\00Out of memory\00Resource busy\00Interrupted system call\00Resource temporarily unavailable\00Invalid seek\00Cross-device link\00Read-only file system\00Directory not empty\00Connection reset by peer\00Operation timed out\00Connection refused\00Host is down\00Host is unreachable\00Address in use\00Broken pipe\00I/O error\00No such device or address\00Block device required\00No such device\00Not a directory\00Is a directory\00Text file busy\00Exec format error\00Invalid argument\00Argument list too long\00Symbolic link loop\00Filename too long\00Too many open files in system\00No file descriptors available\00Bad file descriptor\00No child process\00Bad address\00File too large\00Too many links\00No locks available\00Resource deadlock would occur\00State not recoverable\00Previous owner died\00Operation canceled\00Function not implemented\00No message of desired type\00Identifier removed\00Device not a stream\00No data available\00Device timeout\00Out of streams resources\00Link has been severed\00Protocol error\00Bad message\00File descriptor in bad state\00Not a socket\00Destination address required\00Message too large\00Protocol wrong type for socket\00Protocol not available\00Protocol not supported\00Socket type not supported\00Not supported\00Protocol family not supported\00Address family not supported by protocol\00Address not available\00Network is down\00Network unreachable\00Connection reset by network\00Connection aborted\00No buffer space available\00Socket is connected\00Socket not connected\00Cannot send after socket shutdown\00Operation already in progress\00Operation in progress\00Stale file handle\00Remote I/O error\00Quota exceeded\00No medium found\00Wrong medium type\00Multihop attempted\00Required key not available\00Key has expired\00Key has been revoked\00Key was rejected by service\00\00\00\00\00\a5\02[\00\f0\01\b5\05\8c\05%\01\83\06\1d\03\94\04\ff\00\c7\031\03\0b\06\bc\01\8f\01\7f\03\ca\04+\00\da\06\af\00B\03N\03\dc\01\0e\04\15\00\a1\06\0d\01\94\02\0b\028\06d\02\bc\02\ff\02]\03\e7\04\0b\07\cf\02\cb\05\ef\05\db\05\e1\02\1e\06E\02\85\00\82\02l\03o\04\f1\00\f3\03\18\05\d9\00\da\03L\06T\02{\01\9d\03\bd\04\00\00Q\00\15\02\bb\00\b3\03m\00\ff\01\85\04/\05\f9\048\00e\01F\01\9f\00\b7\06\a8\01s\02S\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00!\04\00\00\00\00\00\00\00\00/\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\005\04G\04V\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\a0\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00F\05`\05n\05a\06\00\00\cf\01\00\00\00\00\00\00\00\00\c9\06\e9\06\f9\06\1e\079\07I\07^\07")
  (data $d1 (i32.const 67844) "\00\0b\01\00"))
